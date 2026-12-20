import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'fare_split_screen.dart';

/// Shown to a driver immediately after they post a ride.
///
/// Displays the ride details and polls every 5 seconds for incoming passenger
/// requests. When a request arrives the driver can accept or reject it inline.
/// Accepting navigates to the fare split screen.
class DriverWaitingScreen extends StatefulWidget {
  final Ride postedRide;

  const DriverWaitingScreen({super.key, required this.postedRide});

  @override
  State<DriverWaitingScreen> createState() => _DriverWaitingScreenState();
}

class _DriverWaitingScreenState extends State<DriverWaitingScreen> {
  List<_RequestRow> _requests = [];
  Timer? _timer;
  int? _myUserId;
  bool _rideActive = true;

  // rideBId → passenger ride, userId → profile, fetched once and reused
  final Map<int, Ride> _rideCache = {};
  final Map<int, RideUser> _userCache = {};

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _init() async {
    _myUserId = await UserPrefs.getUserId();
    _poll();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _poll());
  }

  Future<void> _poll() async {
    if (!mounted || _myUserId == null) return;
    try {
      final matches = await client.guest.getPendingRequestsForDriver(
        _myUserId!,
      );
      await _hydratePassengerInfo(matches);
      // Check if the ride is still active.
      final ride = await client.guest.getMyRideStatus(_myUserId!);
      if (mounted) {
        setState(() {
          _rideActive =
              ride != null &&
              (ride.status == 'searching' || ride.status == 'matched');

          // Merge incoming matches with existing rows so that any request
          // the driver is currently accepting/rejecting keeps its in-progress
          // state instead of being reset to pending by the poll.
          final existingById = {for (final r in _requests) r.match.id: r};
          _requests = matches.map((m) {
            final existing = existingById[m.id];
            if (existing != null && existing.state != _RequestState.pending) {
              // Keep the in-progress state; update the match data.
              return _RequestRow(match: m, state: existing.state);
            }
            return _RequestRow(match: m, state: _RequestState.pending);
          }).toList();
        });
      }
    } catch (_) {
      // Keep showing last state on transient network errors.
    }
  }

  /// Resolve the passenger ride and profile behind each pending request so
  /// the driver sees a name and route, not an opaque ride id.
  Future<void> _hydratePassengerInfo(List<RideMatch> matches) async {
    for (final match in matches) {
      final rideId = match.rideBId;
      if (!_rideCache.containsKey(rideId)) {
        try {
          final ride = await client.guest.getRideById(rideId);
          if (ride != null) {
            _rideCache[rideId] = ride;
            if (!_userCache.containsKey(ride.userId)) {
              try {
                final user = await client.guest.getUserById(ride.userId);
                if (user != null) _userCache[ride.userId] = user;
              } catch (_) {}
            }
          }
        } catch (_) {}
      }
    }
  }

  Future<void> _accept(_RequestRow row) async {
    setState(() => row.state = _RequestState.accepting);
    try {
      await client.guest.acceptRequest(row.match.id!);

      // Fetch the passenger's ride and profile for the fare split screen.
      Ride? passengerRide = _rideCache[row.match.rideBId];
      String partnerName = 'Passenger';
      try {
        passengerRide ??= await client.guest.getRideById(row.match.rideBId);
        if (passengerRide != null) {
          _rideCache[row.match.rideBId] = passengerRide;
          final user = await client.guest.getUserById(passengerRide.userId);
          if (user != null) partnerName = user.name;
        }
      } catch (_) {}

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => FareSplitScreen(
            myRide: widget.postedRide,
            partnerRide: passengerRide ?? widget.postedRide,
            partnerName: partnerName,
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => row.state = _RequestState.pending);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Accept failed: $e')),
        );
      }
    }
  }

  Future<void> _reject(_RequestRow row) async {
    setState(() => row.state = _RequestState.rejecting);
    try {
      await client.guest.rejectRequest(row.match.id!);
      _poll();
    } catch (e) {
      if (mounted) {
        setState(() => row.state = _RequestState.pending);
      }
    }
  }

  Future<Ride?> _fetchRide(int rideId) async {
    try {
      return await client.guest.getRideById(rideId);
    } catch (_) {
      return null;
    }
  }

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    return '${diff.inHours} hr ago';
  }

  String _formatTime(DateTime dt) {
    final local = dt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  @override
  Widget build(BuildContext context) {
    final ride = widget.postedRide;
    final windowEnd = ride.departureTime.add(
      Duration(minutes: ride.flexMinutes),
    );
    final minLeft = windowEnd
        .difference(DateTime.now())
        .inMinutes
        .clamp(0, 999);

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Waiting for Passengers',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ride posted confirmation banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF00C896).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF00C896).withValues(alpha: 0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFF00C896),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Ride posted successfully!',
                      style: TextStyle(
                        color: Color(0xFF00C896),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _RideDetail(
                  icon: Icons.location_on,
                  color: const Color(0xFF00C896),
                  text: ride.pickupAddress,
                ),
                const SizedBox(height: 4),
                _RideDetail(
                  icon: Icons.location_on,
                  color: Colors.redAccent,
                  text: ride.dropAddress,
                ),
                const SizedBox(height: 4),
                _RideDetail(
                  icon: Icons.event_seat,
                  color: Colors.white54,
                  text:
                      '${ride.availableSeats ?? 1} seat(s) · flex ±${ride.flexMinutes} min',
                ),
                const SizedBox(height: 4),
                _RideDetail(
                  icon: Icons.timer,
                  color: minLeft < 5 ? Colors.orange : Colors.white54,
                  text: !_rideActive
                      ? 'Post expired'
                      : ride.status == 'matched'
                      ? 'Matched — still accepting until seats are full'
                      : 'Post active · closes in $minLeft min',
                ),
              ],
            ),
          ),

          // Live poll indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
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
                const Text(
                  'Checking for new requests every 5 s',
                  style: TextStyle(
                    color: Color(0xFF00C896),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Section title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              _requests.isEmpty
                  ? 'No requests yet'
                  : '${_requests.length} request(s)',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: _requests.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _requests.length,
                    itemBuilder: (_, i) => _buildRequestCard(_requests[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestCard(_RequestRow row) {
    final match = row.match;
    final isBusy = row.state != _RequestState.pending;
    final passengerRide = _rideCache[match.rideBId];
    final passengerUser = passengerRide == null
        ? null
        : _userCache[passengerRide.userId];
    final passengerName = passengerUser?.name ?? 'Passenger';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFF4A90E2),
                radius: 20,
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$passengerName wants to join your ride',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      passengerUser?.phone ??
                          'Passenger ride #${match.rideBId}',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '● Pending',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          if (passengerRide != null) ...[
            const SizedBox(height: 12),
            _RideDetail(
              icon: Icons.location_on,
              color: const Color(0xFF00C896),
              text:
                  '${passengerRide.pickupAddress} → ${passengerRide.dropAddress}',
            ),
            const SizedBox(height: 4),
            _RideDetail(
              icon: Icons.schedule,
              color: Colors.white54,
              text:
                  'Departure ${_formatTime(passengerRide.departureTime)} · ${_timeAgo(passengerRide.createdAt)}',
            ),
          ],
          const SizedBox(height: 14),

          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: isBusy && row.state == _RequestState.rejecting
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.redAccent,
                          ),
                        )
                      : const Icon(Icons.close, size: 16),
                  label: const Text('Reject'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: const BorderSide(color: Colors.redAccent),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: isBusy ? null : () => _reject(row),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  icon: isBusy && row.state == _RequestState.accepting
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check, size: 16),
                  label: const Text('Accept'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C896),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: isBusy ? null : () => _accept(row),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.people_outline,
              size: 64,
              color: Colors.white.withValues(alpha: 0.15),
            ),
            const SizedBox(height: 16),
            const Text(
              'Your ride is live',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Passengers can see your post and request to join.\nYou\'ll see their requests here in real time.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestRow {
  final RideMatch match;
  _RequestState state;
  _RequestRow({required this.match, required this.state});
}

enum _RequestState { pending, accepting, rejecting }

class _RideDetail extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  const _RideDetail({
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
