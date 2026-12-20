import 'package:flutter/material.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'driver_registration_screen.dart';
import 'home_screen.dart';
import 'passenger_registration_screen.dart';

/// Role selection, shown after first registration and again from the
/// profile screen whenever the user wants to switch. One account works for
/// both roles — choosing here only stores the preference and sends the user
/// to the matching registration details screen the first time.
class RoleSelectionScreen extends StatefulWidget {
  final bool firstTime;

  const RoleSelectionScreen({super.key, this.firstTime = true});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  bool _saving = false;
  String? _error;

  Future<void> _choose(String role) async {
    if (_saving) return;
    final userId = await UserPrefs.getUserId();
    if (userId == null) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final user = await client.guest.saveRole(userId, role);
      await UserPrefs.saveRole(user.role ?? role);
      if (!mounted) return;

      final next = role == 'driver'
          ? const DriverRegistrationScreen(firstTime: true)
          : const PassengerRegistrationScreen(firstTime: true);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => next),
      );
    } catch (e) {
      setState(() {
        _saving = false;
        _error = 'Could not save your role. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      appBar: widget.firstTime
          ? null
          : AppBar(
              backgroundColor: const Color(0xFF0D1B2A),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              title: const Text(
                'Switch Role',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'How do you want to use RideBridge?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'You can switch between roles anytime — the same account '
                'works for both.',
                style: TextStyle(color: Colors.white54, fontSize: 15),
              ),
              const SizedBox(height: 36),

              _RoleCard(
                icon: Icons.drive_eta,
                color: const Color(0xFF00C896),
                title: "I'm a Driver",
                subtitle:
                    'I have a vehicle and want to share my ride.\nOffer a ride',
                busy: _saving,
                onTap: () => _choose('driver'),
              ),
              const SizedBox(height: 16),
              _RoleCard(
                icon: Icons.person_search,
                color: const Color(0xFF4A90E2),
                title: "I'm a Passenger",
                subtitle: 'I need a ride to my destination.\nFind a ride',
                busy: _saving,
                onTap: () => _choose('passenger'),
              ),

              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(
                  _error!,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 13),
                ),
              ],
              const SizedBox(height: 24),
              if (!widget.firstTime)
                Center(
                  child: TextButton(
                    onPressed: _saving
                        ? null
                        : () => Navigator.pop(context, true),
                    child: const Text(
                      'Keep my current role',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                )
              else
                const Center(
                  child: Text(
                    'Driver details are verified before rides can be posted.',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final bool busy;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: busy ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(Icons.arrow_forward_ios, color: color, size: 16),
          ],
        ),
      ),
    );
  }
}
