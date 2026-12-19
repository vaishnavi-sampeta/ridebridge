import 'package:flutter/material.dart';
import '../widgets/upi_pay_button.dart';

class FareSplitScreen extends StatefulWidget {
  final String partnerName;
  final String partnerUpiId;
  const FareSplitScreen({super.key, required this.partnerName, this.partnerUpiId = ''});

  @override
  State<FareSplitScreen> createState() => _FareSplitScreenState();
}

class _FareSplitScreenState extends State<FareSplitScreen> {
  // Mock fare data — replace with client.fare.calculateFare() call
  final double _distanceKm = 18.5;
  final double _fuelPrice = 103.0;
  final double _mileage = 15.0;
  final double _toll = 40.0;
  final double _detourKm = 2.0;

  late double _fuelCost;
  late double _detourCost;
  late double _totalCost;
  late double _perPerson;

  final _upiController = TextEditingController();
  bool _paid = false;

  @override
  void initState() {
    super.initState();
    _fuelCost = (_distanceKm / _mileage) * _fuelPrice;
    _detourCost = (_detourKm / _mileage) * _fuelPrice;
    _totalCost = _fuelCost + _toll + _detourCost;
    _perPerson = _totalCost / 2;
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
            style:
                TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
                  Column(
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
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00C896).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Matched',
                        style: TextStyle(
                            color: Color(0xFF00C896), fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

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
                  _FareRow('⛽ Fuel (${_distanceKm}km @ ₹$_fuelPrice/L)',
                      _fuelCost),
                  _FareRow('🛣️ Toll', _toll),
                  _FareRow('↩️ Detour (${_detourKm}km)', _detourCost),
                  const Divider(color: Colors.white12, height: 24),
                  _FareRow('Total', _totalCost, isBold: true),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Per person share
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF00C896).withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: const Color(0xFF00C896).withOpacity(0.4)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Your share',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  Text(
                    '₹${_perPerson.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Color(0xFF00C896),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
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
                  style:
                      TextStyle(color: Colors.white54, fontSize: 13)),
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

            // Pay button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _paid ? Colors.grey : const Color(0xFF00C896),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.payment, color: Colors.white),
                label: Text(
                  _paid ? '✓ Payment Initiated' : 'Pay ₹${_perPerson.toStringAsFixed(0)} via UPI',
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                onPressed: _paid ? null : _payUpi,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Opens GPay / PhonePe with pre-filled amount',
              style: TextStyle(color: Colors.white38, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _payUpi() async {
    final upiId = _upiController.text.trim();
    if (upiId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter partner's UPI ID")),
      );
      return;
    }
    final amount = _perPerson.toStringAsFixed(2);
    final upiUrl =
        'upi://pay?pa=$upiId&pn=${Uri.encodeComponent(widget.partnerName)}&am=$amount&cu=INR&tn=${Uri.encodeComponent('RideBridge Fare')}';

    final uri = Uri.parse(upiUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      setState(() => _paid = true);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('No UPI app found. Install GPay or PhonePe.')),
        );
      }
    }
  }
}

class _FareRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool isBold;

  const _FareRow(this.label, this.amount, {this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  color: isBold ? Colors.white : Colors.white70,
                  fontSize: isBold ? 15 : 14,
                  fontWeight:
                      isBold ? FontWeight.bold : FontWeight.normal)),
          Text('₹${amount.toStringAsFixed(0)}',
              style: TextStyle(
                  color: isBold ? Colors.white : Colors.white70,
                  fontSize: isBold ? 15 : 14,
                  fontWeight:
                      isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
