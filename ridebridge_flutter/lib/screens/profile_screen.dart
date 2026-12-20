import 'package:flutter/material.dart';
import 'package:ridebridge_client/ridebridge_client.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'driver_home_screen.dart';
import 'driver_ratings_screen.dart';
import 'driver_registration_screen.dart';
import 'passenger_home_screen.dart';
import 'passenger_registration_screen.dart';
import 'role_selection_screen.dart';

/// Real profile screen: loads the signed-in user's row, shows role and
/// verification status, allows editing contact details, switching roles,
/// and viewing driver ratings.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  RideUser? _user;
  DriverProfile? _driverProfile;
  bool _loading = true;
  bool _editing = false;
  bool _saving = false;
  String? _error;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _emergencyCtrl = TextEditingController();
  final _photoCtrl = TextEditingController();
  final _upiCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _emergencyCtrl.dispose();
    _photoCtrl.dispose();
    _upiCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null) {
      setState(() => _loading = false);
      return;
    }
    try {
      final user = await client.guest.getUserById(userId);
      DriverProfile? driver;
      if (user?.role == 'driver') {
        try {
          driver = await client.guest.getMyDriverProfile(userId);
        } catch (_) {}
      }
      if (!mounted) return;
      setState(() {
        _user = user;
        _driverProfile = driver;
        if (user != null) _fillControllers(user);
        _loading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Could not load profile: $e';
          _loading = false;
        });
      }
    }
  }

  void _fillControllers(RideUser user) {
    _nameCtrl.text = user.name;
    _emailCtrl.text = user.email ?? '';
    _emergencyCtrl.text = user.emergencyContact ?? '';
    _photoCtrl.text = user.photoUrl ?? '';
    _upiCtrl.text = user.upiId ?? '';
  }

  Future<void> _save() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null) return;
    setState(() => _saving = true);
    try {
      final updated = await client.guest.saveProfile(
        userId: userId,
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        emergencyContact: _emergencyCtrl.text.trim().isEmpty
            ? null
            : _emergencyCtrl.text.trim(),
        photoUrl: _photoCtrl.text.trim().isEmpty
            ? null
            : _photoCtrl.text.trim(),
        upiId: _upiCtrl.text.trim().isEmpty ? null : _upiCtrl.text.trim(),
      );
      await UserPrefs.saveUser(
        id: updated.id!,
        name: updated.name,
        phone: updated.phone,
        role: updated.role,
      );
      if (!mounted) return;
      setState(() {
        _user = updated;
        _editing = false;
        _saving = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not save profile: $e';
        });
      }
    }
  }

  Future<void> _switchRole() async {
    // Push role selection. When the user completes the registration flow the
    // stack ends at the new role-specific dashboard via pushReplacement there,
    // so just push without waiting for a return value.
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RoleSelectionScreen(firstTime: false),
      ),
    );
    // If the user cancelled (popped back), just reload the profile data.
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;
    final role = user?.role;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: _saving
                ? null
                : () => _editing ? _save() : setState(() => _editing = true),
            child: Text(
              _editing ? 'Save' : 'Edit',
              style: const TextStyle(
                color: Color(0xFF00C896),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            )
          : user == null
          ? Center(
              child: Text(
                _error ?? 'Profile unavailable.',
                style: const TextStyle(color: Colors.white54),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundColor: Color(0xFF00C896),
                    child: Icon(Icons.person, size: 48, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '⭐ ${user.reliabilityScore.toStringAsFixed(1)} '
                    'Reliability Score',
                    style: const TextStyle(
                      color: Color(0xFF00C896),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _roleBadge(role),
                  if (role == 'driver') ...[
                    const SizedBox(height: 8),
                    _driverStatusCard(),
                  ],
                  const SizedBox(height: 20),

                  // Stats row
                  Row(
                    children: [
                      _StatCard('${user.totalRides}', 'Rides'),
                      const SizedBox(width: 12),
                      const _StatCard('—', 'Saved'),
                      const SizedBox(width: 12),
                      const _StatCard('—', 'CO₂ Saved'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _ProfileField(
                    label: 'Full Name',
                    controller: _nameCtrl,
                    icon: Icons.person,
                    enabled: _editing,
                  ),
                  const SizedBox(height: 14),
                  _ProfileField(
                    label: 'Phone',
                    controller: TextEditingController(text: user.phone),
                    icon: Icons.phone,
                    enabled: false,
                  ),
                  const SizedBox(height: 14),
                  _ProfileField(
                    label: 'Email',
                    controller: _emailCtrl,
                    icon: Icons.alternate_email,
                    enabled: _editing,
                    hint: 'you@example.com',
                  ),
                  const SizedBox(height: 14),
                  _ProfileField(
                    label: 'Emergency Contact',
                    controller: _emergencyCtrl,
                    icon: Icons.emergency,
                    enabled: _editing,
                    hint: '10-digit number',
                  ),
                  const SizedBox(height: 14),
                  _ProfileField(
                    label: 'Profile Photo (link)',
                    controller: _photoCtrl,
                    icon: Icons.photo_camera,
                    enabled: _editing,
                    hint: 'https://…',
                  ),
                  const SizedBox(height: 14),
                  _ProfileField(
                    label: 'UPI ID',
                    controller: _upiCtrl,
                    icon: Icons.account_balance_wallet,
                    enabled: _editing,
                    hint: 'yourname@upi',
                  ),
                  const SizedBox(height: 28),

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

                  // Role switch
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF4A90E2),
                        side: const BorderSide(color: Color(0xFF4A90E2)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _switchRole,
                      icon: const Icon(Icons.swap_horiz, size: 18),
                      label: const Text(
                        'Switch Role',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Role-specific actions
                  if (role == 'driver') ...[
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFFFC107),
                          side: const BorderSide(color: Color(0xFFFFC107)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DriverRatingsScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.star, size: 18),
                        label: const Text(
                          'View Driver Ratings',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF00C896),
                          side: const BorderSide(color: Color(0xFF00C896)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DriverRegistrationScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.badge, size: 18),
                        label: const Text(
                          'Driver Details & Verification',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ] else if (role == 'passenger')
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF4A90E2),
                          side: const BorderSide(color: Color(0xFF4A90E2)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PassengerRegistrationScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.edit_note, size: 18),
                        label: const Text(
                          'Passenger Details',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }

  Widget _roleBadge(String? role) {
    final isDriver = role == 'driver';
    final color = isDriver ? const Color(0xFF00C896) : const Color(0xFF4A90E2);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        isDriver
            ? 'Driver'
            : (role == 'passenger' ? 'Passenger' : 'Role not set'),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _driverStatusCard() {
    final verified = _driverProfile?.verified ?? false;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: (verified ? const Color(0xFF00C896) : Colors.orange).withValues(
          alpha: 0.1,
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: verified ? const Color(0xFF00C896) : Colors.orange,
        ),
      ),
      child: Row(
        children: [
          Icon(
            verified ? Icons.verified : Icons.hourglass_top,
            size: 16,
            color: verified ? const Color(0xFF00C896) : Colors.orange,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              verified
                  ? 'Documents verified — rides can be posted'
                  : 'Documents pending verification',
              style: TextStyle(
                color: verified ? const Color(0xFF00C896) : Colors.orange,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  const _StatCard(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool enabled;
  final String? hint;

  const _ProfileField({
    required this.label,
    required this.controller,
    required this.icon,
    required this.enabled,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          enabled: enabled,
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
              borderSide: const BorderSide(
                color: Color(0xFF00C896),
                width: 1.5,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
