import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/upi_pay_button.dart';

class FareSplitScreen extends StatefulWidget {
  final String partnerName;
  final String partnerUpiId;

  const FareSplitScreen({
    super.key,
    required this.partnerName,
    this.partnerUpiId = '',
  });

  @override
  State<FareSplitScreen> createState() => _FareSplitScreenState();
}

class _FareSplitScreenState extends State<FareSplitScreen> {
  // ── Ride data (replace with actual values from matching engine) ──
  final double _totalDistKmA = 8.0;    // You: Kukatpally → Miyapur
  final double _totalDistKmB = 4.0;    // Partner: Kukatpally → Nizampet
  final double _sharedKm = 4.0;        // Both travel together
  final double _detourKmForB = 1.5;    // You drove 1.5km extra to pick up B → B pays
  final double _waitingMinutesB = 3.0; // B was 3 min late → B pays
  final double _waitingMinutesA = 0.0; // A wasn't waiting early
  final double _fuelPrice = 103.0;
  final double _mileage = 15.0;
  final double _toll = 40.0;
  final DateTime _departureTime = DateTime(2026, 12, 19, 8, 30); // 8:30 AM peak

  final _upiController = TextEditingController();

  // Computed values
  late _FareData _fare;

  @override
  void initState() {
    super.initState();
    _fare = _compute();
    _upiController.text = widget.partnerUpiId;
  }

  _FareData _compute() {
    // Surge multiplier based on time
    final hour = _departureTime.hour;
    final mins = hour * 60 + _departureTime.minute;
    double surge = 1.0;
    String surgeLabel = 'Normal';
    if (mins >= 480 && mins <= 600) { surge = 1.3; surgeLabel = 'Peak hour 1.3×'; }
    else if (mins >= 1020 && mins <= 1200) { surge = 1.3; surgeLabel = 'Peak hour 1.3×'; }
    else if (mins >= 1380 || mins <= 300) { surge = 1.1; surgeLabel = 'Late night 1.1×'; }

    final costPerKm = (_fuelPrice / _mileage) * surge;
    final actualShared = min(_sharedKm, min(_totalDistKmA, _totalDistKmB));
    final soloKmA = (_totalDistKmA - actualShared).clamp(0.0, double.infinity);
    final soloKmB = (_totalDistKmB - actualShared).clamp(0.0, double.infinity);

    // Fuel
    final sharedFuel = actualShared * costPerKm;
    final soloFuelA = soloKmA * costPerKm;
    final soloFuelB = soloKmB * costPerKm;

    // Detour — B pays (B caused the detour)
    final detourCost = _detourKmForB * costPerKm;

    // Waiting — each pays their own
    final waitCostB = _waitingMinutesB * 2.0; // ₹2/min
    final waitCostA = _waitingMinutesA * 2.0;

    // Toll split
    final sharedRatio = _totalDistKmA > 0 ? actualShared / _totalDistKmA : 0.5;
    final sharedToll = _toll * sharedRatio;
    final soloTollA = _toll * (1 - sharedRatio);

    // Final shares
    final shareA = (sharedFuel / 2) + soloFuelA + (sharedToll / 2) + soloTollA + waitCostA;
    final shareB = (sharedFuel / 2) + soloFuelB + (sharedToll / 2) + detourCost + waitCostB;

    return _FareData(
      shareA: shareA,
      shareB: shareB,
      totalCost: shareA + shareB,
      sharedFuel: sharedFuel,
      soloFuelA: soloFuelA,
      soloFuelB: soloFuelB,
      detourCost: detourCost,
      waitCostA: waitCostA,
      waitCostB: waitCostB,
      sharedToll: sharedToll,
      soloTollA: soloTollA,
      actualSharedKm: actualShared,
      soloKmA: soloKmA,
      soloKmB: soloKmB,
      surge: surge,
      surgeLabel: surgeLabel,
    );
  }

  @override
  Widget build(BuildContext context) {
    final f = _fare;
    final partnerFirst = widget.partnerName.split(' ')[0];

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Fare Split',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          if (f.surge > 1.0)
            Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.5)),
              ),
              child: Text(f.surgeLabel,
                  style: const TextStyle(
                      color: Colors.orange,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Partner card
            _PartnerCard(name: widget.partnerName),
            const SizedBox(height: 16),

            // Route diagram
            _RouteDiagram(
              totalKmA: _totalDistKmA,
              totalKmB: _totalDistKmB,
              sharedKm: f.actualSharedKm,
              detourKm: _detourKmForB,
              partnerName: partnerFirst,
            ),
            const SizedBox(height: 16),

            // Your breakdown
            _BreakdownCard(
              title: 'Your Share',
              color: const Color(0xFF00C896),
              total: f.shareA,
              items: [
                _Item('⛽ Shared fuel (${f.actualSharedKm.toStringAsFixed(1)}km ÷ 2)', f.sharedFuel / 2, 'You split with $partnerFirst'),
                if (f.soloFuelA > 0) _Item('⛽ Your solo fuel (${f.soloKmA.toStringAsFixed(1)}km)', f.soloFuelA, 'You travel alone after dropoff'),
                _Item('🛣️ Shared toll ÷ 2', f.sharedToll / 2, 'Split equally'),
                if (f.soloTollA > 0) _Item('🛣️ Solo toll', f.soloTollA, 'Your solo segment'),
                if (f.waitCostA > 0) _Item('⏱️ Waiting cost', f.waitCostA, 'You arrived early'),
              ],
            ),
            const SizedBox(height: 12),

            // Partner breakdown
            _BreakdownCard(
              title: "$partnerFirst's Share",
              color: const Color(0xFF90CAF9),
              total: f.shareB,
              items: [
                _Item('⛽ Shared fuel (${f.actualSharedKm.toStringAsFixed(1)}km ÷ 2)', f.sharedFuel / 2, 'Split with you'),
                if (f.soloFuelB > 0) _Item('⛽ Solo fuel (${f.soloKmB.toStringAsFixed(1)}km)', f.soloFuelB, 'Travels alone'),
                _Item('🛣️ Shared toll ÷ 2', f.sharedToll / 2, 'Split equally'),
                if (f.detourCost > 0) _Item('↩️ Detour (${_detourKmForB}km)', f.detourCost, '$partnerFirst caused the detour'),
                if (f.waitCostB > 0) _Item('⏱️ Waiting (${_waitingMinutesB.toInt()} min)', f.waitCostB, '$partnerFirst was late'),
              ],
            ),
            const SizedBox(height: 16),

            // Summary cards
            Row(
              children: [
                _ShareSummaryCard(label: 'You pay', amount: f.shareA, km: _totalDistKmA, color: const Color(0xFF00C896)),
                const SizedBox(width: 12),
                _ShareSummaryCard(label: '$partnerFirst pays', amount: f.shareB, km: _totalDistKmB, color: const Color(0xFF90CAF9)),
              ],
            ),
            const SizedBox(height: 20),

            // Fairness note
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2A3A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Text('⚖️', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Why the difference?',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(
                          '$partnerFirst pays extra for the ${_detourKmForB}km detour and ${_waitingMinutesB.toInt()}min wait they caused.',
                          style: const TextStyle(color: Colors.white54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // UPI input
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Partner's UPI ID",
                  style: TextStyle(color: Colors.white54, fontSize: 13)),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _upiController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'e.g. arjun@upi',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.account_balance_wallet, color: Color(0xFF00C896)),
                filled: true,
                fillColor: const Color(0xFF1A2A3A),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF00C896), width: 1.5)),
              ),
            ),
            const SizedBox(height: 20),

            UpiPayButton(
              upiId: _upiController.text,
              payeeName: widget.partnerName,
              amount: f.shareB,
            ),
          ],
        ),
      ),
    );
  }
}

// Data class
class _FareData {
  final double shareA, shareB, totalCost;
  final double sharedFuel, soloFuelA, soloFuelB;
  final double detourCost, waitCostA, waitCostB;
  final double sharedToll, soloTollA;
  final double actualSharedKm, soloKmA, soloKmB;
  final double surge;
  final String surgeLabel;

  const _FareData({
    required this.shareA, required this.shareB, required this.totalCost,
    required this.sharedFuel, required this.soloFuelA, required this.soloFuelB,
    required this.detourCost, required this.waitCostA, required this.waitCostB,
    required this.sharedToll, required this.soloTollA,
    required this.actualSharedKm, required this.soloKmA, required this.soloKmB,
    required this.surge, required this.surgeLabel,
  });
}

class _Item {
  final String label, subtitle;
  final double amount;
  const _Item(this.label, this.amount, this.subtitle);
}

// Widgets
class _PartnerCard extends StatelessWidget {
  final String name;
  const _PartnerCard({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF1A2A3A), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          const CircleAvatar(backgroundColor: Color(0xFF00C896), child: Icon(Icons.person, color: Colors.white)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const Text('Your ride partner', style: TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: const Color(0xFF00C896).withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
            child: const Text('Matched ✓', style: TextStyle(color: Color(0xFF00C896), fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _RouteDiagram extends StatelessWidget {
  final double totalKmA, totalKmB, sharedKm, detourKm;
  final String partnerName;
  const _RouteDiagram({required this.totalKmA, required this.totalKmB, required this.sharedKm, required this.detourKm, required this.partnerName});

  @override
  Widget build(BuildContext context) {
    final sharedRatio = (sharedKm / totalKmA).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF1A2A3A), borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Route Overview', style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          const Text('You', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Row(children: [
            Expanded(flex: (sharedRatio * 100).toInt(), child: Container(height: 12, decoration: const BoxDecoration(color: Color(0xFF00C896), borderRadius: BorderRadius.horizontal(left: Radius.circular(6))))),
            Expanded(flex: ((1 - sharedRatio) * 100).toInt().clamp(1, 100), child: Container(height: 12, decoration: BoxDecoration(color: const Color(0xFF00C896).withOpacity(0.3), borderRadius: const BorderRadius.horizontal(right: Radius.circular(6))))),
          ]),
          const SizedBox(height: 8),
          Text(partnerName, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Row(children: [
            Expanded(flex: (sharedRatio * 100).toInt(), child: Container(height: 12, decoration: const BoxDecoration(color: Color(0xFF90CAF9), borderRadius: BorderRadius.horizontal(left: Radius.circular(6))))),
            Expanded(flex: ((1 - sharedRatio) * 100).toInt().clamp(1, 100), child: Container(height: 12, color: Colors.transparent)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            const Icon(Icons.people, color: Color(0xFF00C896), size: 13),
            const SizedBox(width: 4),
            Text('${sharedKm.toStringAsFixed(1)}km shared', style: const TextStyle(color: Color(0xFF00C896), fontSize: 12)),
            if (detourKm > 0) ...[
              const SizedBox(width: 12),
              const Icon(Icons.alt_route, color: Colors.orange, size: 13),
              const SizedBox(width: 4),
              Text('${detourKm}km detour', style: const TextStyle(color: Colors.orange, fontSize: 12)),
            ],
            const Spacer(),
            Text('${totalKmA}km / ${totalKmB}km', style: const TextStyle(color: Colors.white38, fontSize: 11)),
          ]),
        ],
      ),
    );
  }
}

class _BreakdownCard extends StatefulWidget {
  final String title;
  final Color color;
  final double total;
  final List<_Item> items;
  const _BreakdownCard({required this.title, required this.color, required this.total, required this.items});

  @override
  State<_BreakdownCard> createState() => _BreakdownCardState();
}

class _BreakdownCardState extends State<_BreakdownCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: widget.color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              children: [
                Text(widget.title, style: TextStyle(color: widget.color, fontWeight: FontWeight.bold, fontSize: 15)),
                const Spacer(),
                Text('₹${widget.total.toStringAsFixed(0)}', style: TextStyle(color: widget.color, fontWeight: FontWeight.bold, fontSize: 20)),
                const SizedBox(width: 8),
                Icon(_expanded ? Icons.expand_less : Icons.expand_more, color: widget.color, size: 20),
              ],
            ),
          ),
          if (_expanded) ...[
            const Divider(color: Colors.white12, height: 20),
            ...widget.items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                        Text(item.subtitle, style: const TextStyle(color: Colors.white38, fontSize: 11)),
                      ],
                    ),
                  ),
                  Text('₹${item.amount.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            )),
          ],
        ],
      ),
    );
  }
}

class _ShareSummaryCard extends StatelessWidget {
  final String label;
  final double amount, km;
  final Color color;
  const _ShareSummaryCard({required this.label, required this.amount, required this.km, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text('₹${amount.toStringAsFixed(0)}', style: TextStyle(color: color, fontSize: 26, fontWeight: FontWeight.bold)),
            Text('${km.toStringAsFixed(1)} km', style: const TextStyle(color: Colors.white38, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
