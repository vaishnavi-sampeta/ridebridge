import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/geo.dart';
import '../utils/user_prefs.dart';
import '../widgets/preset_location_field.dart';
import 'fare_split_screen.dart';
import 'onboarding_screen.dart';

// ---------------------------------------------------------------------------
// Find Matches / Passenger view
//
// A passenger opens this screen to browse all live driver posts.
// Every 5 seconds the list refreshes automatically.
// Tapping "Request Ride" on a post sends a request to the driver.
// The card then shows "Waiting for driver..." and continues polling until
// the driver accepts — at which point a green banner appears and the fare
// split screen opens.
// ---------------------------------------------------------------------------

class MatchResultsScreen extends StatefulWidget {
  const MatchResultsScreen({super.key});

  @override
  State<MatchResultsScreen> createState() => _MatchResultsScreenState();
}

class _MatchResultsScreenState extends State<MatchResultsScreen> {
  int? _myUserId;
  String? _myName;
  bool _loading = true;

  List<Ride> _driverPosts = [];
  // driverRideId → latest RideMatch for my request (null = not requested yet)
  final Map<int, RideMatch?> _myRequests = {};
  // driverRideId → whether we already showed the accepted screen
  final Set<int> _shownAccepted = {};

  Timer? _pollTimer;
  String _statusMessage = '';

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _init() async {
    _myUserId = await UserPrefs.getUserId();
    _myName = await UserPrefs.getUserName();
    setState(() => _loading = false);
    _poll();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) => _poll());
  }

  Future<void> _poll() async {
    if (!mounted) return;
    try {
      final posts = await client.guest.getDriverPosts();
      // Show all driver posts — do not filter out the current user's own post.
      // In a demo both roles are tested from the same device; filtering by
      // userId hides the only visible post when driver and passenger share
      // the same stored identity.
      if (mounted) {
        setState(() {
          _driverPosts = posts;
          _statusMessage = posts.isEmpty
              ? 'No rides posted yet — be the first to post!'
              : '${posts.length} driver post(s) live';
        });
      }

      // Check status of any pending requests
      if (_myUserId != null) {
        for (final entry in _myRequests.entries.toList()) {
          final driverRideId = entry.key;
          final current = entry.value;
          if (current == null || current.status == 'pending') {
            try {
              final updated = await client.guest.getRequestStatus(
                passengerUserId: _myUserId!,
                driverRideId: driverRideId,
              );
              if (mounted && updated != null) {
                setState(() => _myRequests[driverRideId] = updated);
                if (updated.status == 'accepted' &&
                    !_shownAccepted.contains(driverRideId)) {
                  _shownAccepted.add(driverRideId);
                  _onAccepted(updated, driverRideId);
                }
              }
            } catch (_) {}
          }
        }
      }
    } catch (e) {
      // Only fall back to demo if we have never loaded real posts.
      // Once real posts are shown, keep showing them even if a poll fails.
      if (_driverPosts.isEmpty && mounted) {
        setState(() {
          _statusMessage = 'Connecting to server…';
        });
      }
    }
  }

  /// Opens a sheet where the passenger enters THEIR OWN pickup and drop.
  /// Those points are what the server uses to measure route overlap, reject
  /// bad-fit rides, and split the fare by shared kilometres.
  Future<void> _requestRide(Ride post) async {
    if (_myUserId == null) {
      _showSnack('Please complete onboarding first.');
      return;
    }
    // Guard: demo posts have no DB id — can't be requested
    if (post.id == null) {
      _showSnack('This is a demo post. Post a real ride to test requesting.');
      return;
    }
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A2A3A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _RequestRideSheet(
        post: post,
        onSubmit: (route) => _sendRequest(post, route),
      ),
    );
  }

  Future<void> _sendRequest(Ride post, _PassengerRoute route) async {
    // Optimistic UI
    setState(
      () => _myRequests[post.id!] = RideMatch(
        rideAId: post.id!,
        rideBId: 0,
        overlapPercent: 0,
        matchScore: 0,
        status: 'pending',
        createdAt: DateTime.now(),
      ),
    );
    try {
      final match = await client.guest.requestRide(
        passengerUserId: _myUserId!,
        driverRideId: post.id!,
        pickupLat: route.pickupLat,
        pickupLng: route.pickupLng,
        pickupAddress: route.pickupAddress,
        dropLat: route.dropLat,
        dropLng: route.dropLng,
        dropAddress: route.dropAddress,
        flexMinutes: post.flexMinutes,
      );
      if (mounted) setState(() => _myRequests[post.id!] = match);
    } catch (e) {
      if (mounted) {
        setState(() => _myRequests.remove(post.id!));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not send request: $e'),
            backgroundColor: const Color(0xFF1A2A3A),
          ),
        );
      }
    }
  }

  void _onAccepted(RideMatch match, int driverRideId) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      // Show notification banner
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          backgroundColor: const Color(0xFF00C896),
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'Driver accepted your request!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );

      // The passenger's own ride carries THEIR pickup/drop — fetch it so the
      // fare split is computed from the passenger's real route.
      Ride? myRide;
      try {
        myRide = await client.guest.getRequestRide(
          passengerUserId: _myUserId!,
          driverRideId: driverRideId,
        );
      } catch (_) {}
      if (!mounted) return;

      // Navigate to fare split
      final post = _driverPosts.where((r) => r.id == driverRideId).firstOrNull;
      if (post != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FareSplitScreen(
              myRide:
                  myRide ??
                  post.copyWith(role: 'passenger', userId: _myUserId ?? 0),
              partnerRide: post,
              partnerName: 'Driver',
            ),
          ),
        );
      }
    });
  }

  /// Passenger rates the driver after a completed ride.
  Future<void> _rateDriver(Ride post) async {
    if (_myUserId == null || post.id == null) return;
    var stars = 5;
    final comment = TextEditingController();

    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1A2A3A),
          title: const Text(
            'Rate your driver',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  return IconButton(
                    icon: Icon(
                      i < stars ? Icons.star : Icons.star_border,
                      color: const Color(0xFFFFC107),
                    ),
                    onPressed: () => setDialogState(() => stars = i + 1),
                  );
                }),
              ),
              TextField(
                controller: comment,
                style: const TextStyle(color: Colors.white),
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Optional comment',
                  hintStyle: TextStyle(color: Colors.white38),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white54),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C896),
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
    final commentText = comment.text.trim();
    comment.dispose();
    if (submitted != true) return;

    try {
      await client.guest.rateDriver(
        driverUserId: post.userId,
        passengerUserId: _myUserId!,
        stars: stars,
        comment: commentText.isEmpty ? null : commentText,
      );
      _showSnack('Thanks! Your rating helps other commuters.');
    } catch (e) {
      _showSnack('Could not save rating: $e');
    }
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFF1A2A3A),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  List<Ride> _demoPosts() => [
    Ride(
      userId: 1,
      pickupLat: 17.4849,
      pickupLng: 78.4138,
      pickupAddress: 'Kukatpally',
      dropLat: 17.4489,
      dropLng: 78.3755,
      dropAddress: 'Hitech City Metro',
      rideType: 'car',
      role: 'driver',
      availableSeats: 3,
      departureTime: DateTime.now().add(const Duration(minutes: 25)),
      flexMinutes: 15,
      isRecurring: false,
      status: 'searching',
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    Ride(
      userId: 2,
      pickupLat: 17.4967,
      pickupLng: 78.3578,
      pickupAddress: 'Miyapur',
      dropLat: 17.4483,
      dropLng: 78.3914,
      dropAddress: 'Madhapur',
      rideType: 'car',
      role: 'driver',
      availableSeats: 2,
      departureTime: DateTime.now().add(const Duration(minutes: 40)),
      flexMinutes: 20,
      isRecurring: true,
      status: 'searching',
      createdAt: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
    Ride(
      userId: 3,
      pickupLat: 17.4756,
      pickupLng: 78.3650,
      pickupAddress: 'JNTU',
      dropLat: 17.4489,
      dropLng: 78.3755,
      dropAddress: 'Hitech City Metro',
      rideType: 'bike',
      role: 'driver',
      availableSeats: 1,
      departureTime: DateTime.now().add(const Duration(minutes: 15)),
      flexMinutes: 10,
      isRecurring: false,
      status: 'searching',
      createdAt: DateTime.now().subtract(const Duration(minutes: 1)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final posts = _driverPosts.isEmpty ? _demoPosts() : _driverPosts;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Find a Ride',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          if (_myName != null)
            Container(
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF4A90E2).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF4A90E2).withValues(alpha: 0.5),
                ),
              ),
              child: Text(
                '👤 $_myName',
                style: const TextStyle(
                  color: Color(0xFF4A90E2),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          // ── Demo: switch to a different user ──────────────────────
          IconButton(
            tooltip: 'Switch user (demo reset)',
            icon: const Icon(Icons.switch_account, color: Colors.white54),
            onPressed: () async {
              await UserPrefs.clear();
              if (!mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                (_) => false,
              );
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Live poll badge
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C896).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF00C896).withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF00C896),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _statusMessage.isNotEmpty
                            ? _statusMessage
                            : 'Live · refreshes every 5 s',
                        style: const TextStyle(
                          color: Color(0xFF00C896),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: posts.isEmpty
                      ? _emptyView()
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: posts.length,
                          itemBuilder: (_, i) => _buildPostCard(posts[i]),
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildPostCard(Ride post) {
    final req = _myRequests[post.id];
    final status = req?.status;

    final departMin = post.departureTime
        .difference(DateTime.now())
        .inMinutes
        .clamp(0, 999);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(16),
        border: status == 'accepted'
            ? Border.all(color: const Color(0xFF00C896), width: 1.5)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Route row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF00C896).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  post.rideType == 'bike'
                      ? Icons.two_wheeler
                      : Icons.directions_car,
                  color: const Color(0xFF00C896),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${post.pickupAddress}  →  ${post.dropAddress}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Departs in $departMin min  ·  ±${post.flexMinutes} min flex',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Chips
          Row(
            children: [
              _chip(
                Icons.event_seat,
                '${post.availableSeats ?? 1} seat(s)',
                const Color(0xFF00C896),
              ),
              const SizedBox(width: 8),
              if (post.isRecurring)
                _chip(Icons.repeat, 'Daily', const Color(0xFF4A90E2)),
            ],
          ),
          const SizedBox(height: 14),

          // Action / status
          if (status == 'accepted') ...[
            _statusBanner(
              color: const Color(0xFF00C896),
              icon: Icons.check_circle,
              text: '✓ Driver accepted — opening fare split…',
              spinner: false,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFFFC107),
                ),
                onPressed: () => _rateDriver(post),
                icon: const Icon(Icons.star, size: 16),
                label: const Text(
                  'Rate driver',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ] else if (status == 'pending')
            _statusBanner(
              color: Colors.orange,
              icon: Icons.hourglass_top,
              text: (req?.overlapPercent ?? 0) > 0
                  ? 'Waiting for driver to accept · '
                        '${req!.overlapPercent.toStringAsFixed(0)}% route overlap'
                  : 'Waiting for driver to accept…',
              spinner: true,
            )
          else if (status == 'rejected')
            _statusBanner(
              color: Colors.redAccent,
              icon: Icons.cancel,
              text: 'Driver rejected — try another ride',
              spinner: false,
            )
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.send, size: 16),
                label: Text(post.id == null ? 'Demo Post' : 'Request Ride'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: post.id == null
                      ? Colors.white24
                      : const Color(0xFF4A90E2),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: post.id == null ? null : () => _requestRide(post),
              ),
            ),
        ],
      ),
    );
  }

  Widget _statusBanner({
    required Color color,
    required IconData icon,
    required String text,
    required bool spinner,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          if (spinner)
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: color),
            )
          else
            Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _emptyView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.directions_car_outlined,
              size: 64,
              color: Colors.white.withValues(alpha: 0.15),
            ),
            const SizedBox(height: 16),
            const Text(
              'No driver posts yet',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'To test the full flow:\n\n'
              '1. Open the app in another browser tab\n'
              '2. Register with a different phone number\n'
              '3. Tap Post a Ride and submit\n'
              '4. Come back here — the post appears\n'
              '5. Tap Request Ride',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white38,
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The passenger's own route entered in the request sheet.
class _PassengerRoute {
  final double pickupLat, pickupLng, dropLat, dropLng;
  final String pickupAddress, dropAddress;
  const _PassengerRoute({
    required this.pickupLat,
    required this.pickupLng,
    required this.pickupAddress,
    required this.dropLat,
    required this.dropLng,
    required this.dropAddress,
  });
}

/// Bottom sheet shown when a passenger taps Request Ride.
///
/// Collects the passenger's own pickup and drop (preset chips included),
/// then hands the resolved coordinates back to the caller.
class _RequestRideSheet extends StatefulWidget {
  final Ride post;
  final Future<void> Function(_PassengerRoute route) onSubmit;

  const _RequestRideSheet({required this.post, required this.onSubmit});

  @override
  State<_RequestRideSheet> createState() => _RequestRideSheetState();
}

class _RequestRideSheetState extends State<_RequestRideSheet> {
  late final TextEditingController _pickupController;
  late final TextEditingController _dropController;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    // Prefill with the driver's stops — most passengers ride nearly the same
    // route and just adjust one end.
    _pickupController = TextEditingController(text: widget.post.pickupAddress);
    _dropController = TextEditingController(text: widget.post.dropAddress);
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _dropController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_pickupController.text.trim().isEmpty ||
        _dropController.text.trim().isEmpty) {
      return;
    }
    setState(() => _sending = true);

    final pickup = presetFor(
      _pickupController.text,
      fallback: PresetLocation(
        widget.post.pickupAddress,
        widget.post.pickupLat,
        widget.post.pickupLng,
      ),
    );
    final drop = presetFor(
      _dropController.text,
      fallback: PresetLocation(
        widget.post.dropAddress,
        widget.post.dropLat,
        widget.post.dropLng,
      ),
    );

    await widget.onSubmit(
      _PassengerRoute(
        pickupLat: pickup.lat,
        pickupLng: pickup.lng,
        pickupAddress: _pickupController.text.trim(),
        dropLat: drop.lat,
        dropLng: drop.lng,
        dropAddress: _dropController.text.trim(),
      ),
    );
    if (mounted) {
      setState(() => _sending = false);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.route, color: Color(0xFF00C896)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Your pickup & drop',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Driver: ${widget.post.pickupAddress} → ${widget.post.dropAddress}',
              style: const TextStyle(color: Colors.white38, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Text(
              'We use YOUR route to measure shared distance and split the fare fairly.',
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
            const SizedBox(height: 16),
            const Text(
              'Pickup',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            PresetLocationField(
              controller: _pickupController,
              hint: 'Where do you start?',
              icon: Icons.location_on,
              iconColor: const Color(0xFF00C896),
            ),
            const SizedBox(height: 16),
            const Text(
              'Drop',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            PresetLocationField(
              controller: _dropController,
              hint: 'Where are you going?',
              icon: Icons.flag,
              iconColor: Colors.redAccent,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C896),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _sending ? null : _submit,
                icon: _sending
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send, size: 18),
                label: Text(
                  _sending ? 'Sending request…' : 'Send Request',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
