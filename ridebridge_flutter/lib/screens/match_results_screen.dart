import 'package:flutter/material.dart';
import 'fare_split_screen.dart';

// Mock data for now — replace with client.ride.findMatches(rideId) call
final _mockMatches = [
  {
    'name': 'Arjun Reddy',
    'pickup': 'Kukatpally',
    'drop': 'Hitech City',
    'time': '8:30 AM',
    'rideType': 'car',
    'matchScore': 0.91,
    'overlap': 0.87,
    'recurring': true,
  },
  {
    'name': 'Priya Sharma',
    'pickup': 'KPHB Colony',
    'drop': 'Madhapur',
    'time': '8:45 AM',
    'rideType': 'car',
    'matchScore': 0.74,
    'overlap': 0.65,
    'recurring': false,
  },
  {
    'name': 'Rahul Nair',
    'pickup': 'Miyapur',
    'drop': 'Gachibowli',
    'time': '8:15 AM',
    'rideType': 'car',
    'matchScore': 0.61,
    'overlap': 0.52,
    'recurring': true,
  },
];

class MatchResultsScreen extends StatelessWidget {
  const MatchResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Top Matches',
            style:
                TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              backgroundColor: const Color(0xFF00C896).withOpacity(0.15),
              label: Text(
                '${_mockMatches.length} found',
                style: const TextStyle(
                    color: Color(0xFF00C896), fontSize: 12),
              ),
            ),
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _mockMatches.length,
        itemBuilder: (context, i) {
          final m = _mockMatches[i];
          return _MatchCard(match: m, rank: i + 1);
        },
      ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  final Map<String, dynamic> match;
  final int rank;

  const _MatchCard({required this.match, required this.rank});

  @override
  Widget build(BuildContext context) {
    final score = (match['matchScore'] as double);
    final overlap = (match['overlap'] as double);
    final scoreColor = score >= 0.8
        ? const Color(0xFF00C896)
        : score >= 0.6
            ? Colors.orange
            : Colors.redAccent;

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
          Row(
            children: [
              // Rank badge
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: rank == 1
                      ? const Color(0xFF00C896)
                      : const Color(0xFF0D1B2A),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text('#$rank',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  match['name'] as String,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ),
              if (match['recurring'] == true)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0).withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('Daily',
                      style: TextStyle(
                          color: Color(0xFF90CAF9), fontSize: 11)),
                ),
            ],
          ),
          const SizedBox(height: 14),

          // Route info
          Row(
            children: [
              const Icon(Icons.trip_origin,
                  color: Color(0xFF00C896), size: 16),
              const SizedBox(width: 6),
              Text(match['pickup'] as String,
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 13)),
              const Spacer(),
              const Icon(Icons.access_time,
                  color: Colors.white38, size: 14),
              const SizedBox(width: 4),
              Text(match['time'] as String,
                  style: const TextStyle(
                      color: Colors.white38, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.location_on,
                  color: Colors.redAccent, size: 16),
              const SizedBox(width: 6),
              Text(match['drop'] as String,
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 13)),
              const Spacer(),
              Icon(
                match['rideType'] == 'car'
                    ? Icons.directions_car
                    : Icons.two_wheeler,
                color: Colors.white38,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Match score bar
          Row(
            children: [
              const Text('Match',
                  style:
                      TextStyle(color: Colors.white54, fontSize: 12)),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: score,
                    backgroundColor: const Color(0xFF0D1B2A),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(scoreColor),
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text('${(score * 100).toInt()}%',
                  style: TextStyle(
                      color: scoreColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13)),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Text('Overlap',
                  style:
                      TextStyle(color: Colors.white54, fontSize: 12)),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: overlap,
                    backgroundColor: const Color(0xFF0D1B2A),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF1565C0)),
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text('${(overlap * 100).toInt()}%',
                  style: const TextStyle(
                      color: Color(0xFF90CAF9),
                      fontWeight: FontWeight.bold,
                      fontSize: 13)),
            ],
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: rank == 1
                    ? const Color(0xFF00C896)
                    : const Color(0xFF1565C0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FareSplitScreen(
                    partnerName: match['name'] as String,
                  ),
                ),
              ),
              child: const Text('Request Match',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
