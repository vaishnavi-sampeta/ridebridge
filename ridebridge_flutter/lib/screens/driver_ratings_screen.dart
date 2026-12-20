import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/user_prefs.dart';

/// Ratings a driver received from passengers who completed rides with
/// them: average stars, individual star rows with comments, and the
/// passenger's first name. Licence/RC documents are never part of this
/// screen — ratings expose stars and comments only.
class DriverRatingsScreen extends StatefulWidget {
  const DriverRatingsScreen({super.key});

  @override
  State<DriverRatingsScreen> createState() => _DriverRatingsScreenState();
}

class _DriverRatingsScreenState extends State<DriverRatingsScreen> {
  bool _loading = true;
  String? _error;
  List<RideRating> _ratings = [];
  final Map<int, String> _passengerNames = {};
  int? _driverUserId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null) {
      setState(() => _loading = false);
      return;
    }
    try {
      final ratings = await client.guest.getDriverRatings(userId);
      final names = <int, String>{};
      for (final rating in ratings) {
        final pid = rating.passengerUserId;
        if (!names.containsKey(pid)) {
          try {
            final passenger = await client.guest.getUserById(pid);
            names[pid] = passenger?.name ?? 'Passenger';
          } catch (_) {
            names[pid] = 'Passenger';
          }
        }
      }
      if (!mounted) return;
      setState(() {
        _driverUserId = userId;
        _ratings = ratings;
        _passengerNames.addAll(names);
        _loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Could not load ratings: $e';
          _loading = false;
        });
      }
    }
  }

  double get _average {
    if (_ratings.isEmpty) return 0;
    final sum = _ratings.fold<int>(0, (a, r) => a + r.stars);
    return sum / _ratings.length;
  }

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inDays > 0) return '${diff.inDays} d ago';
    if (diff.inHours > 0) return '${diff.inHours} hr ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes} min ago';
    return 'just now';
  }

  @override
  Widget build(BuildContext context) {
    final avg = _average;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Driver Ratings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2A3A),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF00C896).withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 4),
                      Text(
                        avg.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Color(0xFF00C896),
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: List.generate(5, (i) {
                                return Icon(
                                  i < avg.round()
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: const Color(0xFFFFC107),
                                  size: 20,
                                );
                              }),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _ratings.isEmpty
                                  ? 'No ratings yet'
                                  : '${_ratings.length} rating(s) from passengers '
                                        'who completed rides with you',
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      _error!,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontSize: 13,
                      ),
                    ),
                  ),
                Expanded(
                  child: _ratings.isEmpty
                      ? _empty()
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _ratings.length,
                          itemBuilder: (_, i) {
                            final rating = _ratings[i];
                            final name =
                                _passengerNames[rating.passengerUserId] ??
                                'Passenger';
                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A2A3A),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 16,
                                        backgroundColor: const Color(
                                          0xFF4A90E2,
                                        ).withValues(alpha: 0.2),
                                        child: const Icon(
                                          Icons.person,
                                          color: Color(0xFF4A90E2),
                                          size: 16,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          name,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        _timeAgo(rating.createdAt),
                                        style: const TextStyle(
                                          color: Colors.white38,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: List.generate(5, (s) {
                                      return Icon(
                                        s < rating.stars
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: const Color(0xFFFFC107),
                                        size: 16,
                                      );
                                    }),
                                  ),
                                  if (rating.comment != null &&
                                      rating.comment!.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      '"${rating.comment}"',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _empty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.star_outline,
              size: 64,
              color: Colors.white.withValues(alpha: 0.15),
            ),
            const SizedBox(height: 16),
            const Text(
              'No ratings yet',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Passengers can rate you after completing a ride with you.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
