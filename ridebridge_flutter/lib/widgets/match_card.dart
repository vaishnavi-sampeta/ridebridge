import 'package:flutter/material.dart';

/// Reusable card widget showing a single match result.
/// Used in MatchResultsScreen.
class MatchCard extends StatelessWidget {
  final String name;
  final String pickupAddress;
  final String dropAddress;
  final String departureTime;
  final String rideType;
  final double matchScore;
  final double overlapPercent;
  final bool isRecurring;
  final int rank;
  final VoidCallback onSelect;

  const MatchCard({
    super.key,
    required this.name,
    required this.pickupAddress,
    required this.dropAddress,
    required this.departureTime,
    required this.rideType,
    required this.matchScore,
    required this.overlapPercent,
    required this.isRecurring,
    required this.rank,
    required this.onSelect,
  });

  Color get _scoreColor => matchScore >= 0.8
      ? const Color(0xFF00C896)
      : matchScore >= 0.6
      ? Colors.orange
      : Colors.redAccent;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(16),
        border: rank == 1
            ? Border.all(color: const Color(0xFF00C896), width: 1.5)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              _RankBadge(rank: rank),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (isRecurring) _DailyBadge(),
            ],
          ),
          const SizedBox(height: 14),

          // Route row
          _RouteRow(
            pickup: pickupAddress,
            drop: dropAddress,
            time: departureTime,
            rideType: rideType,
          ),
          const SizedBox(height: 14),

          // Score bars
          _ScoreBar(label: 'Match', value: matchScore, color: _scoreColor),
          const SizedBox(height: 6),
          _ScoreBar(
            label: 'Overlap',
            value: overlapPercent,
            color: const Color(0xFF1565C0),
          ),
          const SizedBox(height: 16),

          // CTA button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: rank == 1
                    ? const Color(0xFF00C896)
                    : const Color(0xFF1565C0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: onSelect,
              child: const Text(
                'Request Match',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  final int rank;
  const _RankBadge({required this.rank});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: rank == 1 ? const Color(0xFF00C896) : const Color(0xFF0D1B2A),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '#$rank',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _DailyBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1565C0).withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'Daily',
        style: TextStyle(color: Color(0xFF90CAF9), fontSize: 11),
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  final String pickup, drop, time, rideType;
  const _RouteRow({
    required this.pickup,
    required this.drop,
    required this.time,
    required this.rideType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Icon(Icons.trip_origin, color: Color(0xFF00C896), size: 16),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                pickup,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ),
            const Icon(Icons.access_time, color: Colors.white38, size: 14),
            const SizedBox(width: 4),
            Text(
              time,
              style: const TextStyle(color: Colors.white38, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.location_on, color: Colors.redAccent, size: 16),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                drop,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ),
            Icon(
              rideType == 'car' ? Icons.directions_car : Icons.two_wheeler,
              color: Colors.white38,
              size: 16,
            ),
          ],
        ),
      ],
    );
  }
}

class _ScoreBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _ScoreBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: const Color(0xFF0D1B2A),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(value * 100).toInt()}%',
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}
