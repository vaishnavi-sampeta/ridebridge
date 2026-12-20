import 'package:flutter/material.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'passenger_home_screen.dart';

/// Passenger registration: contact and identity details that make rides
/// safer — emergency contact, college/company ID and a profile photo —
/// alongside the name and email already on the profile.
class PassengerRegistrationScreen extends StatefulWidget {
  final bool firstTime;

  const PassengerRegistrationScreen({super.key, this.firstTime = false});

  @override
  State<PassengerRegistrationScreen> createState() =>
      _PassengerRegistrationScreenState();
}

class _PassengerRegistrationScreenState
    extends State<PassengerRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _idCtrl = TextEditingController();
  final _emergencyCtrl = TextEditingController();
  final _photoCtrl = TextEditingController();

  final _phone = ValueNotifier<String?>(null);
  bool _loading = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _idCtrl.dispose();
    _emergencyCtrl.dispose();
    _photoCtrl.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final userId = await UserPrefs.getUserId();
    String? phone;
    try {
      if (userId != null) {
        final user = await client.guest.getUserById(userId);
        if (user != null) {
          _nameCtrl.text = user.name;
          _emailCtrl.text = user.email ?? '';
          _idCtrl.text = user.collegeCompanyId ?? '';
          _emergencyCtrl.text = user.emergencyContact ?? '';
          _photoCtrl.text = user.photoUrl ?? '';
          phone = user.phone;
        }
      }
    } catch (_) {}
    if (!mounted) return;
    _phone.value = phone ?? await UserPrefs.getUserPhone();
    setState(() => _loading = false);
  }

  void _fillDemo({bool ravi = false}) {
    setState(() {
      if (ravi) {
        _nameCtrl.text = 'Ravi Kumar';
        _emailCtrl.text = 'ravi.kumar@bvrit.ac.in';
        _idCtrl.text = 'BVRIT-2023-EC-078';
        _emergencyCtrl.text = '9000099988';
        _photoCtrl.text = 'https://example.com/photo-ravi.jpg';
      } else {
        _nameCtrl.text = 'Priya Sharma';
        _emailCtrl.text = 'priya.sharma@bvrit.ac.in';
        _idCtrl.text = 'BVRIT-2023-CS-042';
        _emergencyCtrl.text = '9000012345';
        _photoCtrl.text = 'https://example.com/photo-priya.jpg';
      }
    });
  }

  Future<void> _save({bool andContinue = false}) async {
    if (!_formKey.currentState!.validate()) return;
    final userId = await UserPrefs.getUserId();
    if (userId == null) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final user = await client.guest.saveProfile(
        userId: userId,
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        collegeCompanyId: _idCtrl.text.trim().isEmpty
            ? null
            : _idCtrl.text.trim(),
        emergencyContact: _emergencyCtrl.text.trim().isEmpty
            ? null
            : _emergencyCtrl.text.trim(),
        photoUrl: _photoCtrl.text.trim().isEmpty
            ? null
            : _photoCtrl.text.trim(),
      );
      await UserPrefs.saveUser(
        id: user.id!,
        name: user.name,
        phone: user.phone,
        role: user.role,
      );
      if (!mounted) return;
      setState(() => _saving = false);
      if (andContinue) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PassengerHomeScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Passenger details saved.'),
            backgroundColor: Color(0xFF1A2A3A),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save details: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
          'Passenger Registration',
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
                    // Demo auto-fill — two passengers
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _fillDemo(),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF4A90E2,
                                ).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(
                                    0xFF4A90E2,
                                  ).withValues(alpha: 0.5),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.auto_fix_high,
                                    color: Color(0xFF4A90E2),
                                    size: 15,
                                  ),
                                  SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      'Priya  (passenger 1)',
                                      style: TextStyle(
                                        color: Color(0xFF4A90E2),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _fillDemo(ravi: true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF9B5DE5,
                                ).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(
                                    0xFF9B5DE5,
                                  ).withValues(alpha: 0.5),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.auto_fix_high,
                                    color: Color(0xFF9B5DE5),
                                    size: 15,
                                  ),
                                  SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      'Ravi  (passenger 2)',
                                      style: TextStyle(
                                        color: Color(0xFF9B5DE5),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _Label('Full Name'),
                    _field(_nameCtrl, Icons.person, 'e.g. Priya Sharma'),
                    const SizedBox(height: 14),

                    _Label('Mobile Number'),
                    TextFormField(
                      enabled: false,
                      controller: TextEditingController(
                        text: _phone.value ?? '',
                      ),
                      style: const TextStyle(color: Colors.white54),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.phone,
                          color: Color(0xFF00C896),
                        ),
                        filled: true,
                        fillColor: const Color(0xFF1A2A3A),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    _Label('Email'),
                    _field(
                      _emailCtrl,
                      Icons.alternate_email,
                      'you@example.com',
                      optional: true,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 14),

                    _Label('College / Company ID (optional)'),
                    _field(
                      _idCtrl,
                      Icons.school,
                      'e.g. BVRIT-2023-CS-042',
                      optional: true,
                    ),
                    const SizedBox(height: 14),

                    _Label('Emergency Contact'),
                    _field(
                      _emergencyCtrl,
                      Icons.emergency,
                      '10-digit number of a person to call',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 14),

                    _Label('Profile Photo (link, optional)'),
                    _field(
                      _photoCtrl,
                      Icons.photo_camera,
                      'https://…',
                      optional: true,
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
                          backgroundColor: const Color(0xFF4A90E2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _saving ? null : () => _save(),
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
                                'Save Passenger Details',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: TextButton(
                        onPressed: _saving
                            ? null
                            : () => _save(andContinue: true),
                        child: const Text(
                          'Continue to Home →',
                          style: TextStyle(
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

  Widget _field(
    TextEditingController controller,
    IconData icon,
    String hint, {
    bool optional = false,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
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
