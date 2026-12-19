import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'fare_split_screen.dart';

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
    'reliabilityScore': 4.8,
    'totalRides': 42,
    'upiId': 'arjun@upi',
    'reasons': [
      '87% route overlap',
      'Same time window ±5 min',
      'Daily commuter Mon–Fri',
    ],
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
    'reliabilityScore': 4.2,
    'totalRides': 18,
    'upiId': 'priya@upi',
    'reasons': [
      '65% route overlap',
      'Time window ±15 min',
      'One-time ride',
    ],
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
    'reliabilityScore': 3.9,
    'totalRides': 9,
    'upiId': 'rahul@upi',
    'reasons': [
      '52% route overlap',
      'Time window ±20 min',
      'Recurring Mon/Wed/Fri',
    ],
  },
];

class MatchResultsScreen extends StatefulWidget {
  const MatchResultsScreen({super.key});

  @override
  State<MatchResultsScreen> createState() => _MatchResultsScreenState();
}

class _MatchResultsScreenState extends State<MatchResultsScreen> {
  bool _showBanner = true;
  final Map<int, String> _requestStatus = {}; // index -> 'pending'|'accepted'|'rejected'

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
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              backgroundColor:
                  const Color(0xFF00C896).withOpacity(0.15),
              label: Text(
                '${_mockMatches.length} found',
                style: const TextStyle(
                    color: Color(0xFF00C896), fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Feature 9: Live notification banner
          if (_showBanner) _LiveMatchBanner(onDismiss: () => setState(() => _showBanner = false)),

          Expanded(
            child: _mockMatches.isEmpty
                // Feature 6: Empty state
                ? _EmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _mockMatches.length,
                    itemBuilder: (context, i) {
                      final m = _mockMatches[i];
                      return _MatchCard(
                        match: m,
                        rank: i + 1,
                        status: _requestStatus[i],
                        onRequest: () => _sendRequest(i, m),
                        onShare: () => _shareViaWhatsApp(m),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Feature 3: Accept/reject flow
  void _sendRequest(int index, Map<String, dynamic> match) {
    setState(() => _requestStatus[index] = 'pending');
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => _MatchRequestDialog(
        name: match['name'] as String,
        onAccept: () {
          Navigator.pop(context);
          setState(() => _requestStatus[index] = 'accepted');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${match['name']} accepted your request! 🎉'),
              backgroundColor: const Color(0xFF00C896),
            ),
          );
          Future.delayed(const Duration(seconds: 1), () {
            if (mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FareSplitScreen(
                    partnerName: match['name'] as String,
                    partnerUpiId: match['upiId'] as String,
                  ),
                ),
              );
            }
          });
        },
        onReject: () {
          Navigator.pop(context);
          setState(() => _requestStatus[index] = 'rejected');
        },
      ),
    );
  }

  // Feature 5: Share via WhatsApp
  Future<void> _shareViaWhatsApp(Map<String, dynamic> match) async {
    final text =
        'Hey! I found a carpool match on RideBridge 🚗\n'
        'Route: ${match['pickup']} → ${match['drop']}\n'
        'Time: ${match['time']}\n'
        'Match score: ${((match['matchScore'] as double) * 100).toInt()}%\n'
        'Join me on RideBridge!';
    final url =
        'whatsapp://send?text=${Uri.encodeComponent(text)}';
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('WhatsApp not installed')),
        );
      }
    }
  }
}

// Feature 9: Live notification banner
class _LiveMatchBanner extends StatelessWidget {
  final VoidCallback onDismiss;
  const _LiveMatchBanner({required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF00C896).withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF00C896).withOpacity(0.5)),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active,
              color: Color(0xFF00C896), size: 18),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'New match just posted on your route!',
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: const Icon(Icons.close,
                color: Colors.white38, size: 16),
          ),
        ],
      ),
    );
  }
}

// Feature 6: Empty state
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.people_outline, color: Colors.white24, size: 72),
          const SizedBox(height: 16),
          const Text('No matches yet',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
            'Be the first to post this route!\nOthers will match with you.',
            style: TextStyle(color: Colors.white38, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00C896),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('Post a Ride',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// Feature 3: Accept/reject dialog
class _MatchRequestDialog extends StatefulWidget {
  final String name;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _MatchRequestDialog({
    required this.name,
    required this.onAccept,
    required this.onReject,
  });

  @override
  State<_MatchRequestDialog> createState() => _MatchRequestDialogState();
}

class _MatchRequestDialogState extends State<_MatchRequestDialog> {
  bool _waiting = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1A2A3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text('Request sent to ${widget.name}',
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold)),
      content: _waiting
          ? const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: Color(0xFF00C896)),
                SizedBox(height: 12),
                Text('Waiting for response...',
                    style: TextStyle(color: Colors.white54)),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Simulate partner response:',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.redAccent),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: widget.onReject,
                        child: const Text('Reject',
                            style: TextStyle(color: Colors.redAccent)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00C896),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: widget.onAccept,
                        child: const Text('Accept',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  final Map<String, dynamic> match;
  final int rank;
  final String? status;
  final VoidCallback onRequest;
  final VoidCallback onShare;

  const _MatchCard({
    required this.match,
    required this.rank,
    required this.status,
    required this.onRequest,
    required this.onShare,
  });

  Color get _scoreColor {
    final score = match['matchScore'] as double;
    return score >= 0.8
        ? const Color(0xFF00C896)
        : score >= 0.6
            ? Colors.orange
            : Colors.redAccent;
  }

  @override
  Widget build(BuildContext context) {
    final score = match['matchScore'] as double;
    final overlap = match['overlap'] as double;
    // Feature 1: Reliability score
    final reliability = match['reliabilityScore'] as double;
    final totalRides = match['totalRides'] as int;
    final reasons = match['reasons'] as List<String>;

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
          // Header
          Row(
            children: [
              Container(
                width: 32, height: 32,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(match['name'] as String,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold)),
                    // Feature 1: Reliability score
                    Row(
                      children: [
                        const Icon(Icons.star,
                            color: Colors.amber, size: 13),
                        const SizedBox(width: 3),
                        Text('$reliability  ·  $totalRides rides',
                            style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 12)),
                      ],
                    ),
                  ],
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
          const SizedBox(height: 12),

          // Route
          Row(
            children: [
              const Icon(Icons.trip_origin,
                  color: Color(0xFF00C896), size: 15),
              const SizedBox(width: 6),
              Text(match['pickup'] as String,
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 13)),
              const Spacer(),
              const Icon(Icons.access_time,
                  color: Colors.white38, size: 13),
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
                  color: Colors.redAccent, size: 15),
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
                size: 15,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Score bars
          _ScoreBar(label: 'Match', value: score, color: _scoreColor),
          const SizedBox(height: 6),
          _ScoreBar(
              label: 'Overlap',
              value: overlap,
              color: const Color(0xFF1565C0)),
          const SizedBox(height: 14),

          // Feature 2: Why this match
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1B2A),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Why this match?',
                    style: TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5)),
                const SizedBox(height: 6),
                ...reasons.map((r) => Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle,
                              color: Color(0xFF00C896), size: 13),
                          const SizedBox(width: 6),
                          Text(r,
                              style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12)),
                        ],
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Action buttons
          if (status == 'accepted')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF00C896).withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: const Color(0xFF00C896).withOpacity(0.5)),
              ),
              child: const Center(
                child: Text('✓ Match Accepted',
                    style: TextStyle(
                        color: Color(0xFF00C896),
                        fontWeight: FontWeight.bold)),
              ),
            )
          else if (status == 'rejected')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.redAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text('✗ Request Rejected',
                    style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold)),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: rank == 1
                          ? const Color(0xFF00C896)
                          : const Color(0xFF1565C0),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding:
                          const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: status == 'pending' ? null : onRequest,
                    child: Text(
                      status == 'pending'
                          ? 'Request Sent...'
                          : 'Request Match',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // Feature 5: Share via WhatsApp
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366).withOpacity(0.15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.share,
                      color: Color(0xFF25D366)),
                  onPressed: onShare,
                  tooltip: 'Share via WhatsApp',
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ScoreBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _ScoreBar(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 52,
          child: Text(label,
              style: const TextStyle(
                  color: Colors.white54, fontSize: 12)),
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
        Text('${(value * 100).toInt()}%',
            style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 13)),
      ],
    );
  }
}
