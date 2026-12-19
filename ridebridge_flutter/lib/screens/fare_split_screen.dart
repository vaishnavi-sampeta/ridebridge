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
  // Mock data — replace with actual ride data from matching engine
  // Example: A goes Kukatpally→Miyapur (8km), B goes Kukatpally→Nizampet (4km)
  final double _totalDistKmA = 8.0;
  final double _totalDistKmB = 4.0;
  final double _sharedKm = 4.0;
  final double _fuelPrice = 103.0;
  final double _mileage = 15.0;
  final double _toll = 40.0;

  final _upiController = TextEditingController();

  // Proportional calculation
  late double _costPerKm;
  late double _sharedSegmentCost;
  late double _soloKmA;
  late double _soloKmB;
  late double _soloACost;
  late double _soloBCost;
  late double _sharedToll;
  late double _soloTollA;
  late double _shareA;
  late double _shareB;
  late double _totalCost;
  late bool _isProportional;

  @override
  void initState() {
    super.initState();
    _calculate();
    _upiController.text = widget.partnerUpiId;
  }

  void _calculate() {
    _costPerKm = _fuelPrice / _mileage;
    final actualShared =
        _sharedKm < _totalDistKmA ? _sharedKm : _totalDistKmA;
    _soloKmA = (_totalDistKmA - actualShared).clamp(0.0, double.infinity);
    _soloKmB = (_totalDistKmB - actualShared).clamp(0.0, double.infinity);
    _sharedSegmentCost = actualShared * _costPerKm;
    _soloACost = _soloKmA * _costPerKm;
    _soloBCost = _soloKmB * _costPerKm;

    // Toll split proportionally
    final sharedRatio =
        _totalDistKmA > 0 ? actualShared / _totalDistKmA : 0.5;
    _sharedToll = _toll * sharedRatio;
    _soloTollA = _toll * (1 - sharedRatio);

    _shareA = (_sharedSegmentCost / 2) + _soloACost + (_sharedToll / 2) + _soloTollA;
    _shareB = (_sharedSegmentCost / 2) + _soloBCost + (_sharedToll / 2);
    _totalCost = _shareA + _shareB;
    _isProportional = _soloKmA > 0 || _soloKmB > 0;
  }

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
        title: const Text('Fare Split',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          if (_isProportional)
            Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF00C896).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: const Color(0xFF00C896).withOpacity(0.5)),
              ),
              child: const Text('Proportional',
                  style: TextStyle(
                      color: Color(0xFF00C896),
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Partner info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2A3A),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFF00C896),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.partnerName,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        const Text('Your ride partner',
                            style: TextStyle(
                                color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00C896).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Matched ✓',
                        style: TextStyle(
                            color: Color(0xFF00C896), fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Route diagram
            _RouteDiagram(
              totalKmA: _totalDistKmA,
              totalKmB: _totalDistKmB,
              sharedKm: _sharedKm,
              partnerName: widget.partnerName,
            ),
            const SizedBox(height: 16),

            // Fare breakdown
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2A3A),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Fare Breakdown',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                  const SizedBox(height: 16),

                  // Shared segment
                  _FareRow(
                    '🤝 Shared (${_sharedKm.toStringAsFixed(1)}km)',
                    _sharedSegmentCost,
                    subtitle: 'Split equally',
                  ),
                  if (_soloKmA > 0)
                    _FareRow(
                      '🚗 Your solo (${_soloKmA.toStringAsFixed(1)}km)',
                      _soloACost,
                      subtitle: 'You pay alone',
                      color: Colors.orange,
                    ),
                  if (_soloKmB > 0)
                    _FareRow(
                      '👤 ${widget.partnerName.split(' ')[0]}\'s solo (${_soloKmB.toStringAsFixed(1)}km)',
                      _soloBCost,
                      subtitle: 'Partner pays alone',
                      color: const Color(0xFF90CAF9),
                    ),
                  _FareRow('🛣️ Toll (shared portion)', _sharedToll,
                      subtitle: 'Split equally'),
                  if (_soloTollA > 0)
                    _FareRow('🛣️ Toll (your solo)', _soloTollA,
                        subtitle: 'You pay alone',
                        color: Colors.orange),
                  const Divider(color: Colors.white12, height: 24),
                  _FareRow('Total', _totalCost, isBold: true),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Per person shares
            Row(
              children: [
                Expanded(
                  child: _ShareCard(
                    label: 'You pay',
                    amount: _shareA,
                    color: const Color(0xFF00C896),
                    km: _totalDistKmA,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ShareCard(
                    label: '${widget.partnerName.split(' ')[0]} pays',
                    amount: _shareB,
                    color: const Color(0xFF90CAF9),
                    km: _totalDistKmB,
                  ),
                ),
              ],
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
                prefixIcon: const Icon(Icons.account_balance_wallet,
                    color: Color(0xFF00C896)),
                filled: true,
                fillColor: const Color(0xFF1A2A3A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                      color: Color(0xFF00C896), width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 20),

            UpiPayButton(
              upiId: _upiController.text,
              payeeName: widget.partnerName,
              amount: _shareB, // you're paying your partner their share
            ),
          ],
        ),
      ),
    );
  }
}

// Route diagram widget
class _RouteDiagram extends StatelessWidget {
  final double totalKmA, totalKmB, sharedKm;
  final String partnerName;

  const _RouteDiagram({
    required this.totalKmA,
    required this.totalKmB,
    required this.sharedKm,
    required this.partnerName,
  });

  @override
  Widget build(BuildContext context) {
    final sharedRatio = (sharedKm / totalKmA).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Route Overview',
              style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),

          // Person A bar
          const Text('You',
              style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                flex: (sharedRatio * 100).toInt(),
                child: Container(
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00C896),
                    borderRadius:
                        BorderRadius.horizontal(left: Radius.circular(6)),
                  ),
                ),
              ),
              Expanded(
                flex: ((1 - sharedRatio) * 100).toInt().clamp(1, 100),
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00C896).withOpacity(0.3),
                    borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(6)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Person B bar
          Text(partnerName.split(' ')[0],
              style:
                  const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                flex: (sharedRatio * 100).toInt(),
                child: Container(
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF90CAF9),
                    borderRadius:
                        BorderRadius.horizontal(left: Radius.circular(6)),
                  ),
                ),
              ),
              Expanded(
                flex: ((1 - sharedRatio) * 100).toInt().clamp(1, 100),
                child: Container(
                  height: 12,
                  color: Colors.transparent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(Icons.people,
                  color: Color(0xFF00C896), size: 13),
              const SizedBox(width: 4),
              Text('${sharedKm.toStringAsFixed(1)}km shared',
                  style: const TextStyle(
                      color: Color(0xFF00C896), fontSize: 12)),
              const Spacer(),
              Text(
                  '${totalKmA.toStringAsFixed(1)}km total · ${totalKmB.toStringAsFixed(1)}km total',
                  style: const TextStyle(
                      color: Colors.white38, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShareCard extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final double km;

  const _ShareCard({
    required this.label,
    required this.amount,
    required this.color,
    required this.km,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(
            '₹${amount.toStringAsFixed(0)}',
            style: TextStyle(
                color: color,
                fontSize: 26,
                fontWeight: FontWeight.bold),
          ),
          Text('${km.toStringAsFixed(1)} km',
              style:
                  const TextStyle(color: Colors.white38, fontSize: 11)),
        ],
      ),
    );
  }
}

class _FareRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool isBold;
  final String? subtitle;
  final Color? color;

  const _FareRow(this.label, this.amount,
      {this.isBold = false, this.subtitle, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        color: isBold ? Colors.white : (color ?? Colors.white70),
                        fontSize: isBold ? 15 : 14,
                        fontWeight: isBold
                            ? FontWeight.bold
                            : FontWeight.normal)),
                if (subtitle != null)
                  Text(subtitle!,
                      style: const TextStyle(
                          color: Colors.white38, fontSize: 11)),
              ],
            ),
          ),
          Text('₹${amount.toStringAsFixed(0)}',
              style: TextStyle(
                  color: isBold ? Colors.white : (color ?? Colors.white70),
                  fontSize: isBold ? 15 : 14,
                  fontWeight:
                      isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
