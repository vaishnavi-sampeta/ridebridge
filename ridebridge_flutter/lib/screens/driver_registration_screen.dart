import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'driver_home_screen.dart';
import 'post_ride_screen.dart';

/// Driver registration: licence and vehicle documents, seat count, and the
/// verification status of those documents. Rides can be posted only after
/// verification, which the server enforces on every post.
class DriverRegistrationScreen extends StatefulWidget {
  final bool firstTime;

  const DriverRegistrationScreen({super.key, this.firstTime = false});

  @override
  State<DriverRegistrationScreen> createState() =>
      _DriverRegistrationScreenState();
}

class _DriverRegistrationScreenState extends State<DriverRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _licenceCtrl = TextEditingController();
  final _licencePhotoCtrl = TextEditingController();
  final _rcCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _numberCtrl = TextEditingController();
  int _seats = 2;

  DriverProfile? _profile;
  bool _loading = true;
  bool _saving = false;
  bool _verifying = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _licenceCtrl.dispose();
    _licencePhotoCtrl.dispose();
    _rcCtrl.dispose();
    _modelCtrl.dispose();
    _numberCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final userId = await UserPrefs.getUserId();
    DriverProfile? profile;
    try {
      if (userId != null)
        profile = await client.guest.getMyDriverProfile(userId);
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      if (profile != null) {
        _profile = profile;
        _licenceCtrl.text = profile.licenceNumber;
        _licencePhotoCtrl.text = profile.licencePhoto ?? '';
        _rcCtrl.text = profile.rcNumber ?? '';
        _modelCtrl.text = profile.vehicleModel;
        _numberCtrl.text = profile.vehicleNumber;
        _seats = profile.seatsAvailable;
      }
      _loading = false;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final userId = await UserPrefs.getUserId();
    if (userId == null) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final saved = await client.guest.saveDriverProfile(
        userId: userId,
        licenceNumber: _licenceCtrl.text.trim(),
        licencePhoto: _licencePhotoCtrl.text.trim().isEmpty
            ? null
            : _licencePhotoCtrl.text.trim(),
        rcNumber: _rcCtrl.text.trim().isEmpty ? null : _rcCtrl.text.trim(),
        vehicleModel: _modelCtrl.text.trim(),
        vehicleNumber: _numberCtrl.text.trim(),
        seatsAvailable: _seats,
      );
      if (!mounted) return;
      setState(() {
        _profile = saved;
        _saving = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Driver details saved — documents pending verification.',
          ),
          backgroundColor: Color(0xFF1A2A3A),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save driver details: $e';
        });
      }
    }
  }

  /// Demo stand-in for the operator document check production would run.
  Future<void> _verify() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null) return;
    setState(() => _verifying = true);
    try {
      final verified = await client.guest.verifyDriverProfile(userId);
      if (!mounted) return;
      setState(() {
        _profile = verified;
        _verifying = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _verifying = false;
          _error = 'Could not verify documents: $e';
        });
      }
    }
  }

  void _continue() {
    final verified = _profile?.verified ?? false;
    final Widget dest = verified
        ? const PostRideScreen()
        : const DriverHomeScreen();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => dest),
    );
  }

  void _fillDemo() {
    setState(() {
      _licenceCtrl.text = 'TS0120230012345';
      _licencePhotoCtrl.text = 'https://example.com/licence-arjun.jpg';
      _rcCtrl.text = 'TS09AB1234';
      _modelCtrl.text = 'Maruti Swift';
      _numberCtrl.text = 'TS09AB1234';
      _seats = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final verified = _profile?.verified ?? false;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: widget.firstTime
            ? null
            : IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
        title: const Text(
          'Driver Registration',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Verification status banner
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color:
                            (verified ? const Color(0xFF00C896) : Colors.orange)
                                .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: verified
                              ? const Color(0xFF00C896)
                              : Colors.orange,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            verified ? Icons.verified : Icons.hourglass_top,
                            color: verified
                                ? const Color(0xFF00C896)
                                : Colors.orange,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              verified
                                  ? 'Documents verified — you can post rides.'
                                  : 'Documents pending verification. Rides '
                                        'can be posted only after verification.',
                              style: TextStyle(
                                color: verified
                                    ? const Color(0xFF00C896)
                                    : Colors.orange,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Demo auto-fill
                    GestureDetector(
                      onTap: _fillDemo,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A90E2).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(
                              0xFF4A90E2,
                            ).withValues(alpha: 0.5),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.auto_fix_high,
                              color: Color(0xFF4A90E2),
                              size: 18,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Tap to fill demo details  (Arjun Reddy)',
                                style: TextStyle(
                                  color: Color(0xFF4A90E2),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.touch_app,
                              color: Color(0xFF4A90E2),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    _Label('Driving Licence Number'),
                    _field(
                      controller: _licenceCtrl,
                      icon: Icons.badge,
                      hint: 'e.g. TS0120250001234',
                    ),
                    const SizedBox(height: 14),

                    _Label('Licence Photo (link, optional)'),
                    _field(
                      controller: _licencePhotoCtrl,
                      icon: Icons.image,
                      hint: 'https://…',
                      optional: true,
                    ),
                    const SizedBox(height: 14),

                    _Label('Vehicle RC Number'),
                    _field(
                      controller: _rcCtrl,
                      icon: Icons.description,
                      hint: 'e.g. TS09AB1234',
                    ),
                    const SizedBox(height: 14),

                    _Label('Vehicle Model'),
                    _field(
                      controller: _modelCtrl,
                      icon: Icons.directions_car,
                      hint: 'e.g. Maruti Swift',
                    ),
                    const SizedBox(height: 14),

                    _Label('Vehicle Number'),
                    _field(
                      controller: _numberCtrl,
                      icon: Icons.numbers,
                      hint: 'e.g. TS09AB1234',
                    ),
                    const SizedBox(height: 20),

                    _Label('Seats Available: $_seats'),
                    Slider(
                      value: _seats.toDouble(),
                      min: 1,
                      max: 8,
                      divisions: 7,
                      activeColor: const Color(0xFF00C896),
                      inactiveColor: const Color(0xFF1A2A3A),
                      label: '$_seats seats',
                      onChanged: (v) => setState(() => _seats = v.toInt()),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Licence and RC details stay private to you — other '
                      'riders never see them.',
                      style: TextStyle(color: Colors.white38, fontSize: 11),
                    ),
                    const SizedBox(height: 24),

                    if (_error != null) ...[
                      Text(
                        _error!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00C896),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _saving ? null : _save,
                        child: _saving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Save Driver Details',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    if ((_profile != null) && !verified)
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.orange,
                            side: const BorderSide(color: Colors.orange),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _verifying ? null : _verify,
                          icon: _verifying
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.verified_user, size: 18),
                          label: const Text(
                            'Verify Documents (demo)',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: TextButton(
                        onPressed: _continue,
                        child: Text(
                          verified
                              ? 'Continue → Post a Ride'
                              : 'Continue to Home',
                          style: const TextStyle(
                            color: Color(0xFF00C896),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    bool optional = false,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        prefixIcon: Icon(icon, color: const Color(0xFF00C896)),
        filled: true,
        fillColor: const Color(0xFF1A2A3A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00C896), width: 1.5),
        ),
      ),
      validator: (v) =>
          optional || (v != null && v.trim().isNotEmpty) ? null : 'Required',
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white54,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    ),
  );
}
