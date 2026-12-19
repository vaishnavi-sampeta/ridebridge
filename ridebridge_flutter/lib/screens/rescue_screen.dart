import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';

/// Ride Rescue screen.
///
/// Pick your latest ride, simulate the driver cancelling, and RideBridge
/// immediately compares every alternative it can offer — a similar carpool,
/// a nearby available driver, a metro connection, a bus, or reposting — by
/// cost and arrival time, and recommends the best one.
class RescueScreen extends StatefulWidget {
  const RescueScreen({super.key});

  @override
  State<RescueScreen> createState() => _RescueScreenState();
}

class _RescueScreenState extends State<RescueScreen> {
  bool _loading = false;
  RescueResult? _result;
  bool _demo = false;
  int? _myRideId;
  String _rideLabel = 'Miyapur → BVRIT Hyderabad';

  @override
  void initState() {
    super.initState();
    _prepareRide();
  }

  Future<void> _prepareRide() async {
    try {
      final rides = await client.ride.myRides();
      if (rides.isEmpty) return;
      final mine = rides.reduce(
        (a, b) => a.createdAt.isAfter(b.createdAt) ? a : b,
      );
      setState(() {
        _myRideId = mine.id;
        _rideLabel = '${mine.pickupAddress} → ${mine.dropAddress}';
      });
    } catch (_) {
      // Demo label stays; the rescue still works on demo data.
    }
  }

  Future<void> _runRescue() async {
    setState(() => _loading = true);
    RescueResult? result;
    var demo = false;
    if (_myRideId != null) {
      try {
        result = await client.rescue.rescueCancelledRide(_myRideId!);
      } catch (_) {
        result = null;
      }
    }
    result ??= _demoResult();
    demo = _myRideId == null;

    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() {
      _result = result;
      _demo = demo;
      _loading = false;
    });
  }

  RescueResult _demoResult() {
    final bus = RescueOption(
      kind: 'bus',
      title: 'Bus connection',
      detail: 'Runs every ~10 min along this corridor',
      costRupees: 15,
      etaMinutes: 42,
    );
    final metro = RescueOption(
      kind: 'metro',
      title: 'Metro Miyapur → KPHB Colony',
      detail: 'Short walk to the station · transfer once · last mile ~1.5 km',
      costRupees: 39,
      etaMinutes: 31,
    );
    final driver = RescueOption(
      kind: 'driver',
      title: 'Nearby available driver',
      detail: '1.2 km from your pickup · departs in 10 min',
      costRupees: 58,
      etaMinutes: 28,
    );
    final carpool = RescueOption(
      kind: 'carpool',
      title: 'Carpool with a matched rider',
      detail:
          'Pickup at your doorstep · 91% match · drop 0.4 km from your destination',
      costRupees: 44,
      etaMinutes: 26,
      partnerName: 'Arjun Reddy',
      upiId: 'arjun@upi',
    );
    final wait = RescueOption(
      kind: 'wait',
      title: 'Repost and wait',
      detail: 'Your ride goes back into matching · no charge',
      costRupees: 0,
      etaMinutes: 999,
    );
    return RescueResult(
      rideId: 0,
      rideLabel: 'Miyapur → BVRIT Hyderabad',
      options: [carpool, driver, metro, bus, wait],
      recommendedKind: 'carpool',
      recommendedTitle: 'Carpool with a matched rider · Arjun Reddy',
      recommendedDetail: carpool.detail,
      recommendedCost: 44,
      recommendedEta: 26,
    );
  }

  IconData _iconFor(String kind) => switch (kind) {
    'carpool' => Icons.groups,
    'driver' => Icons.directions_car,
    'metro' => Icons.directions_subway,
    'bus' => Icons.directions_bus,
    _ => Icons.schedule,
  };

  String _labelFor(String kind) => switch (kind) {
    'carpool' => 'Carpool',
    'driver' => 'Nearby driver',
    'metro' => 'Metro',
    'bus' => 'Bus',
    _ => 'Repost',
  };

  @override
  Widget build(BuildContext context) {
    final result = _result;
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Ride Rescue',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Driver cancelled? 🛟',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _demo
                  ? 'Demo rescue for $_rideLabel — post rides for live data.'
                  : 'Alternatives compared by cost and arrival time for $_rideLabel.',
              style: const TextStyle(color: Colors.white54, fontSize: 14),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C896),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _loading ? null : _runRescue,
                icon: _loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.sos, color: Colors.white),
                label: Text(
                  _result == null
                      ? 'Simulate cancellation & rescue'
                      : 'Rescue again',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            if (result != null) ...[
              _RecommendedCard(
                icon: _iconFor(result.recommendedKind),
                kindLabel: _labelFor(result.recommendedKind),
                title: result.recommendedTitle,
                detail: result.recommendedDetail,
                cost: result.recommendedCost,
                eta: result.recommendedEta,
              ),
              const SizedBox(height: 16),
              const Text(
                'All alternatives',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              ...result.options.map(
                (o) => _OptionCard(
                  icon: _iconFor(o.kind),
                  kindLabel: _labelFor(o.kind),
                  title: o.partnerName == null
                      ? o.title
                      : '${o.title} · ${o.partnerName}',
                  detail: o.detail,
                  cost: o.costRupees,
                  eta: o.etaMinutes,
                  recommended: o.kind == result.recommendedKind,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Carpool fares are RideBridge\'s usual fuel + toll split — '
                'no surge, no commission. Public transport prices are demo '
                'constants until live feeds are plugged in.',
                style: TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  final IconData icon;
  final String kindLabel;
  final String title;
  final String detail;
  final double cost;
  final double eta;
  const _RecommendedCard({
    required this.icon,
    required this.kindLabel,
    required this.title,
    required this.detail,
    required this.cost,
    required this.eta,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF00C896).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00C896), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF00C896), size: 22),
              const SizedBox(width: 8),
              Text(
                'Recommended · $kindLabel',
                style: const TextStyle(
                  color: Color(0xFF00C896),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            detail,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _Pill(label: '₹${cost.toStringAsFixed(0)}', highlight: true),
              const SizedBox(width: 10),
              _Pill(label: 'Arrives in ${eta.toStringAsFixed(0)} min'),
            ],
          ),
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final IconData icon;
  final String kindLabel;
  final String title;
  final String detail;
  final double cost;
  final double eta;
  final bool recommended;
  const _OptionCard({
    required this.icon,
    required this.kindLabel,
    required this.title,
    required this.detail,
    required this.cost,
    required this.eta,
    this.recommended = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: recommended
              ? const Color(0xFF00C896).withOpacity(0.5)
              : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$kindLabel — $title',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${cost.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Color(0xFF90CAF9),
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Text(
                eta >= 999 ? 'unknown' : '${eta.toStringAsFixed(0)} min',
                style: const TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final bool highlight;
  const _Pill({required this.label, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: highlight
            ? const Color(0xFF00C896).withOpacity(0.2)
            : const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: highlight ? const Color(0xFF00C896) : Colors.white70,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
