import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Reusable UPI payment button.
/// Opens GPay / PhonePe with pre-filled amount.
class UpiPayButton extends StatefulWidget {
  final String upiId;
  final String payeeName;
  final double amount;
  final VoidCallback? onSuccess;

  /// When true the user is the driver: the link requests the passenger's
  /// share instead of paying it.
  final bool collectMode;

  const UpiPayButton({
    super.key,
    required this.upiId,
    required this.payeeName,
    required this.amount,
    this.onSuccess,
    this.collectMode = false,
  });

  @override
  State<UpiPayButton> createState() => _UpiPayButtonState();
}

class _UpiPayButtonState extends State<UpiPayButton> {
  bool _paid = false;
  bool _loading = false;

  String get _upiUrl {
    final amount = widget.amount.toStringAsFixed(2);
    return 'upi://pay'
        '?pa=${widget.upiId}'
        '&pn=${Uri.encodeComponent(widget.payeeName)}'
        '&am=$amount'
        '&cu=INR'
        '&tn=${Uri.encodeComponent('RideBridge Fare Split')}';
  }

  Future<void> _launch() async {
    if (widget.upiId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Partner's UPI ID is missing")),
      );
      return;
    }

    setState(() => _loading = true);
    final uri = Uri.parse(_upiUrl);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        setState(() => _paid = true);
        widget.onSuccess?.call();
      } else {
        if (mounted) {
          _showNoAppDialog();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showNoAppDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A2A3A),
        title: const Text(
          'No UPI App Found',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Install GPay, PhonePe or Paytm to pay via UPI.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Color(0xFF00C896))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _paid
                  ? Colors.grey.shade700
                  : const Color(0xFF00C896),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: _loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Icon(
                    _paid ? Icons.check_circle : Icons.payment,
                    color: Colors.white,
                  ),
            label: Text(
              _paid
                  ? '✓ Payment Initiated'
                  : (widget.collectMode
                        ? 'Request ₹${widget.amount.toStringAsFixed(0)} via UPI'
                        : 'Pay ₹${widget.amount.toStringAsFixed(0)} via UPI'),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            onPressed: (_paid || _loading) ? null : _launch,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _paid
              ? 'Check GPay / PhonePe to confirm'
              : (widget.collectMode
                    ? 'Sends a UPI request to your partner'
                    : 'Opens GPay · PhonePe · Paytm'),
          style: const TextStyle(color: Colors.white38, fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
