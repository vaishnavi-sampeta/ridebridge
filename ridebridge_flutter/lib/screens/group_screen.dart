import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';

/// Smart Group Route Optimizer screen.
///
/// Matches one driver with up to three commuters heading the same way,
/// shows the chosen pickup/drop sequence, the extra distance it adds, and
/// every rider's individual segment-based fare. The plan totals exactly
/// fuel + toll.
class GroupScreen extends StatefulWidget {
  const GroupScreen({super.key});

  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> {
  bool _loading = true;
  GroupPlan? _plan;
  bool _demo = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    GroupPlan? plan;
    var demo = false;
    try {
      plan = await client.group.getGroupPlan(null);
      if (plan.passengers.length < 2) {
        // Not enough live commuters yet — show the demo plan.
        demo = true;
      }
    } catch (_) {
      demo = true;
    }
    if (demo) plan = _demoPlan();
    if (!mounted) return;
    setState(() {
      _plan = plan;
      _demo = demo;
      _loading = false;
    });
  }

  GroupPlan _demoPlan() {
    final driver = GroupFare(
      name: 'Driver (you)',
      role: 'driver',
      pickupAddress: 'Kukatpally',
      dropAddress: 'Hitech City Metro',
      fareRupees: 61,
      detourKm: 0,
      delayMinutes: 0,
      upiId: null,
    );
    final arjun = GroupFare(
      name: 'Arjun Reddy',
      role: 'passenger',
      pickupAddress: 'KPHB Colony',
      dropAddress: 'Hitech City Metro',
      fareRupees: 38,
      detourKm: 1.4,
      delayMinutes: 3,
      upiId: 'arjun@upi',
    );
    final priya = GroupFare(
      name: 'Priya Sharma',
      role: 'passenger',
      pickupAddress: 'Miyapur',
      dropAddress: 'Madhapur',
      fareRupees: 45,
      detourKm: 2.1,
      delayMinutes: 5,
      upiId: 'priya@upi',
    );
    final rahul = GroupFare(
      name: 'Rahul Nair',
      role: 'passenger',
      pickupAddress: 'JNTU',
      dropAddress: 'Hitech City Metro',
      fareRupees: 29,
      detourKm: 0.8,
      delayMinutes: 2,
      upiId: 'rahul@upi',
    );
    return GroupPlan(
      rideId: 0,
      driverName: 'Driver (you)',
      driverUpiId: null,
      sequence: [
        'Kukatpally',
        'KPHB Colony (pickup)',
        'Miyapur (pickup)',
        'JNTU (pickup)',
        'Madhapur (drop)',
        'Hitech City Metro (drop)',
      ],
      totalKm: 14.8,
      extraKm: 4.3,
      fuelCost: 101,
      tollAmount: 72,
      totalCost: 173,
      driverFare: 61,
      costCapHolds: true,
      passengers: [driver, arjun, priya, rahul],
    );
  }

  @override
  Widget build(BuildContext context) {
    final plan = _plan;
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Group Ride',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: _NoProfitBadge(),
          ),
        ],
      ),
      body: _loading || plan == null
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'One car, four commuters 🚗',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _demo
                        ? 'Demo plan — post rides to build a live group.'
                        : 'Best pickup sequence with segment-based fares for ${plan.passengers.length} riders.',
                    style: const TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 20),

                  // ── Sequence ──
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A2A3A),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Driving sequence',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (var i = 0; i < plan.sequence.length; i++)
                              _SequenceChip(
                                order: i + 1,
                                label: plan.sequence[i],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Totals ──
                  Row(
                    children: [
                      _MetricCard(
                        label: 'Total route',
                        value: '${plan.totalKm.toStringAsFixed(1)} km',
                        color: const Color(0xFF90CAF9),
                      ),
                      const SizedBox(width: 12),
                      _MetricCard(
                        label: 'Extra vs solo',
                        value: '+${plan.extraKm.toStringAsFixed(1)} km',
                        color: Colors.orange,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A2A3A),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: plan.costCapHolds
                            ? const Color(0xFF00C896).withOpacity(0.5)
                            : Colors.redAccent.withOpacity(0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          plan.costCapHolds
                              ? Icons.verified
                              : Icons.error_outline,
                          color: plan.costCapHolds
                              ? const Color(0xFF00C896)
                              : Colors.redAccent,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '₹${plan.fuelCost.toStringAsFixed(0)} fuel + ₹${plan.tollAmount.toStringAsFixed(0)} toll = ₹${plan.totalCost.toStringAsFixed(0)} total'
                            '${plan.costCapHolds ? ' ✓ cost cap holds' : ' — check failed'}',
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Individual fares',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...plan.passengers.map((rider) {
                    final isDriver = rider.role == 'driver';
                    return _FareCard(
                      name: rider.name,
                      role: rider.role,
                      route: '${rider.pickupAddress} → ${rider.dropAddress}',
                      fare: rider.fareRupees,
                      detourKm: rider.detourKm,
                      delayMinutes: rider.delayMinutes,
                      color: isDriver
                          ? const Color(0xFF00C896)
                          : const Color(0xFF90CAF9),
                    );
                  }),
                  const SizedBox(height: 8),
                  const Text(
                    'Fares are charged per route segment: everyone on board '
                    'shares that segment\'s fuel, detour legs go to the '
                    'passenger who caused them, and the toll is split only '
                    'among riders passing the toll section.',
                    style: TextStyle(color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            ),
    );
  }
}

class _SequenceChip extends StatelessWidget {
  final int order;
  final String label;
  const _SequenceChip({required this.order, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B2A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 10,
            backgroundColor: const Color(0xFF00C896).withOpacity(0.2),
            child: Text(
              '$order',
              style: const TextStyle(
                color: Color(0xFF00C896),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MetricCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FareCard extends StatelessWidget {
  final String name;
  final String role;
  final String route;
  final double fare;
  final double detourKm;
  final double delayMinutes;
  final Color color;
  const _FareCard({
    required this.name,
    required this.role,
    required this.route,
    required this.fare,
    required this.detourKm,
    required this.delayMinutes,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.2),
            child: Icon(
              role == 'driver' ? Icons.drive_eta : Icons.person,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role == 'driver' ? '$name · driver share' : name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  route,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
                if (detourKm > 0.05)
                  Text(
                    'Detour ${detourKm.toStringAsFixed(1)} km · adds ~${delayMinutes.toStringAsFixed(0)} min',
                    style: const TextStyle(
                      color: Colors.orange,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '₹${fare.toStringAsFixed(0)}',
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _NoProfitBadge extends StatelessWidget {
  const _NoProfitBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF00C896).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF00C896).withOpacity(0.5)),
      ),
      child: const Text(
        'No profit: total = fuel + toll',
        style: TextStyle(
          color: Color(0xFF00C896),
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
