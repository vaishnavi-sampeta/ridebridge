import 'package:flutter/material.dart';

import '../client.dart';

/// Personal impact dashboard: kilometres shared, CO2 kept out of the air
/// (0.12 kg per shared km) and rupees saved versus riding alone. Falls back
/// to demo numbers when the server has none yet.
class ImpactScreen extends StatefulWidget {
  const ImpactScreen({super.key});

  @override
  State<ImpactScreen> createState() => _ImpactScreenState();
}

class _ImpactData {
  final double ridesShared;
  final double sharedKm;
  final double co2SavedKg;
  final double rupeesSaved;
  final bool isDemo;

  const _ImpactData({
    required this.ridesShared,
    required this.sharedKm,
    required this.co2SavedKg,
    required this.rupeesSaved,
    this.isDemo = false,
  });

  factory _ImpactData.zero({bool isDemo = false}) => _ImpactData(
    ridesShared: 0,
    sharedKm: 0,
    co2SavedKg: 0,
    rupeesSaved: 0,
    isDemo: isDemo,
  );
}

class _ImpactScreenState extends State<ImpactScreen> {
  bool _loading = true;
  _ImpactData _data = _ImpactData.zero();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final impact = await client.impact.getMyImpact();
      if (!mounted) return;
      setState(() {
        _data = _ImpactData(
          ridesShared: impact['ridesShared'] ?? 0,
          sharedKm: impact['sharedKm'] ?? 0,
          co2SavedKg: impact['co2SavedKg'] ?? 0,
          rupeesSaved: impact['rupeesSaved'] ?? 0,
        );
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _data = _ImpactData(
          ridesShared: 4,
          sharedKm: 58.5,
          co2SavedKg: 58.5 * 0.12,
          rupeesSaved: 412,
          isDemo: true,
        );
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final trees = _data.co2SavedKg / 10; // ~10 kg CO2 absorbed per tree-year

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Your Impact',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pooling with RideBridge 🌱',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _data.isDemo
                        ? 'Demo numbers — post and match rides to fill this in.'
                        : 'Across every ride you shared instead of driving alone.',
                    style: const TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      _MetricCard(
                        icon: '🛣️',
                        value: '${_data.sharedKm.toStringAsFixed(1)} km',
                        label: 'Shared kilometres',
                        color: const Color(0xFF00C896),
                      ),
                      const SizedBox(width: 12),
                      _MetricCard(
                        icon: '🌱',
                        value: '${_data.co2SavedKg.toStringAsFixed(1)} kg',
                        label: 'CO₂ saved (0.12 kg/km)',
                        color: const Color(0xFF66BB6A),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _MetricCard(
                        icon: '₹',
                        value: '₹${_data.rupeesSaved.toStringAsFixed(0)}',
                        label: 'Saved vs riding alone',
                        color: const Color(0xFF90CAF9),
                      ),
                      const SizedBox(width: 12),
                      _MetricCard(
                        icon: '🤝',
                        value: _data.ridesShared.toInt().toString(),
                        label: 'Rides shared',
                        color: const Color(0xFFFFB74D),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A2A3A),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF00C896).withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Text('🌳', style: TextStyle(fontSize: 28)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Roughly equivalent to',
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${trees.toStringAsFixed(1)} tree-years of CO₂ absorbed',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                '1 tree ≈ 10 kg CO₂ absorbed per year',
                                style: TextStyle(
                                  color: Colors.white38,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'How we count it',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const _HowRow(
                    'Shared km',
                    'The shorter of the two matched routes, per accepted match.',
                  ),
                  const _HowRow(
                    'CO₂ saved',
                    'Shared km × 0.12 kg — one car kept off the road.',
                  ),
                  const _HowRow(
                    '₹ saved',
                    'What riding your route alone would cost in fuel, minus your pooled share.',
                  ),
                  const _HowRow(
                    'No profit',
                    'Every pooled ride costs exactly fuel + toll, split fairly.',
                  ),
                ],
              ),
            ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String icon;
  final String value;
  final String label;
  final Color color;
  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(icon, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _HowRow extends StatelessWidget {
  final String title;
  final String body;
  const _HowRow(this.title, this.body);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: Color(0xFF00C896), size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  body,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
