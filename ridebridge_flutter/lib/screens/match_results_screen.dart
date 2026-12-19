import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'fare_split_screen.dart';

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
      if (mounted) {
        setState(() {
          _driverPosts = posts;
          _statusMessage = posts.isEmpty
              ? 'No rides posted yet'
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
    } catch (_) {
      if (_driverPosts.isEmpty && mounted) {
        setState(() {
          _driverPosts = _demoPosts();
          _statusMessage = 'Demo posts (server unreachable)';
        });
      }
    }
  }

  Future<void> _requestRide(Ride post) async {
    if (_myUserId == null) return;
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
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

      // Navigate to fare split
      final post = _driverPosts.where((r) => r.id == driverRideId).firstOrNull;
      if (post != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FareSplitScreen(
              myRide: post.copyWith(role: 'passenger', userId: _myUserId ?? 0),
              partnerRide: post,
              partnerName: 'Driver',
            ),
          ),
        );
      }
    });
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
              margin: const EdgeInsets.only(right: 12),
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
          if (status == 'accepted')
            _statusBanner(
              color: const Color(0xFF00C896),
              icon: Icons.check_circle,
              text: '✓ Driver accepted — opening fare split…',
              spinner: false,
            )
          else if (status == 'pending')
            _statusBanner(
              color: Colors.orange,
              icon: Icons.hourglass_top,
              text: 'Waiting for driver to accept…',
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
                label: const Text('Request Ride'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A90E2),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => _requestRide(post),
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
              'No rides posted yet',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Drivers will appear here as soon as they post.\nCheck back in a moment.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
