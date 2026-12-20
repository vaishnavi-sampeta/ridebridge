import 'package:flutter/material.dart';

import '../client.dart';
import '../utils/user_prefs.dart';
import 'driver_ratings_screen.dart';
import 'driver_registration_screen.dart';
import 'driver_waiting_screen.dart';
import 'impact_screen.dart';
import 'onboarding_screen.dart';
import 'post_ride_screen.dart';
import 'profile_screen.dart';
import 'role_selection_screen.dart';

/// Home dashboard shown to drivers after login + verification.
/// Green accent, driver-focused actions only.
class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  String? _userName;
  bool _verified = false;

  static const _green = Color(0xFF00C896);
  static const _bg = Color(0xFF0D1B2A);
  static const _card = Color(0xFF1A2A3A);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final userId = await UserPrefs.getUserId();
    final name = await UserPrefs.getUserName();
    bool verified = false;
    if (userId != null) {
      try {
        final p = await client.guest.getMyDriverProfile(userId);
        verified = p?.verified ?? false;
      } catch (_) {}
    }
    if (mounted)
      setState(() {
        _userName = name;
        _verified = verified;
      });
  }

  Future<void> _openPostRide() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null || !mounted) return;

    try {
      final ride = await client.guest.getMyRideStatus(userId);
      final active =
          ride != null &&
          ride.role == 'driver' &&
          (ride.status == 'searching' || ride.status == 'matched');
      if (active && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DriverWaitingScreen(postedRide: ride),
          ),
        );
        return;
      }
    } catch (_) {}

    if (!_verified) {
      _showVerificationNeeded();
      return;
    }

    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PostRideScreen(),
        ),
      );
    }
  }

  void _showVerificationNeeded() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _card,
        title: const Text(
          'Documents not verified',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'You need to complete driver registration and get your documents verified before you can post rides.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white38),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _green),
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DriverRegistrationScreen(),
                ),
              );
            },
            child: const Text(
              'Complete Registration',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openActiveRide() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null || !mounted) return;
    try {
      final ride = await client.guest.getMyRideStatus(userId);
      if (ride != null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DriverWaitingScreen(postedRide: ride),
          ),
        );
        return;
      }
    } catch (_) {}
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No active ride found. Post one first.'),
          backgroundColor: Color(0xFF1A2A3A),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final first = _userName?.split(' ').first ?? 'Driver';

    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── App bar / hero header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0D2A1E), Color(0xFF0D1B2A)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Logo
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _green.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.directions_car,
                            color: _green,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'RideBridge',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const Spacer(),
                        // Role badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _green.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: _green.withOpacity(0.4)),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.drive_eta, color: _green, size: 14),
                              SizedBox(width: 4),
                              Text(
                                'Driver',
                                style: TextStyle(
                                  color: _green,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Profile
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ProfileScreen(),
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: _green.withOpacity(0.2),
                            child: const Icon(
                              Icons.person,
                              color: _green,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        // Demo: switch user
                        GestureDetector(
                          onTap: () async {
                            await UserPrefs.clear();
                            if (!context.mounted) return;
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (_) => const OnboardingScreen(),
                              ),
                              (_) => false,
                            );
                          },
                          child: const Tooltip(
                            message: 'Switch user (demo)',
                            child: Icon(
                              Icons.switch_account,
                              color: Colors.white38,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Hey, $first! 👋',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Ready to offer a ride today?',
                      style: TextStyle(color: Colors.white54, fontSize: 15),
                    ),
                    const SizedBox(height: 16),
                    // Verification status pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: (_verified ? _green : Colors.orange).withOpacity(
                          0.12,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: (_verified ? _green : Colors.orange)
                              .withOpacity(0.4),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _verified ? Icons.verified : Icons.hourglass_top,
                            color: _verified ? _green : Colors.orange,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _verified
                                ? 'Documents verified — rides enabled'
                                : 'Docs pending — tap to complete registration',
                            style: TextStyle(
                              color: _verified ? _green : Colors.orange,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Action grid ───────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Post a Ride — primary CTA
                  _BigActionCard(
                    icon: Icons.add_location_alt_rounded,
                    title: 'Post a Ride',
                    subtitle: 'Share your pickup, drop & departure time',
                    color: _green,
                    locked: !_verified,
                    lockedHint: 'Verify documents first',
                    onTap: _openPostRide,
                  ),
                  const SizedBox(height: 14),

                  // My Active Ride
                  _BigActionCard(
                    icon: Icons.wifi_tethering_rounded,
                    title: 'My Active Ride',
                    subtitle: 'View incoming requests & manage matches',
                    color: const Color(0xFF00B4D8),
                    onTap: _openActiveRide,
                  ),
                  const SizedBox(height: 14),

                  // Two smaller cards side by side
                  Row(
                    children: [
                      Expanded(
                        child: _SmallActionCard(
                          icon: Icons.star_rounded,
                          title: 'My Ratings',
                          subtitle: 'View passenger reviews',
                          color: const Color(0xFFFFB703),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const DriverRatingsScreen(),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _SmallActionCard(
                          icon: Icons.eco_rounded,
                          title: 'My Impact',
                          subtitle: 'km · CO₂ · ₹ saved',
                          color: const Color(0xFF52B788),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ImpactScreen(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Switch role
                  _SwitchRoleBanner(currentRole: 'driver'),

                  const SizedBox(height: 28),

                  // How it works
                  const Text(
                    'Driver flow',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _Step('1', 'Post a ride — set pickup, drop, time & seats'),
                  _Step(
                    '2',
                    'Passengers request to join; you accept one by one',
                  ),
                  _Step('3', 'Fare is split automatically; collect via UPI'),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared small widgets ──────────────────────────────────────────────────

class _BigActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool locked;
  final String? lockedHint;
  final VoidCallback onTap;

  const _BigActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
    this.locked = false,
    this.lockedHint,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: (locked ? Colors.white24 : color).withOpacity(0.4),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (locked ? Colors.white24 : color).withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: locked ? Colors.white38 : color,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: locked ? Colors.white38 : Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (locked) ...[
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.lock_outline,
                          color: Colors.white38,
                          size: 14,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    locked ? (lockedHint ?? subtitle) : subtitle,
                    style: const TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: locked ? Colors.white24 : color,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _SmallActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchRoleBanner extends StatelessWidget {
  final String currentRole;
  const _SwitchRoleBanner({required this.currentRole});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const RoleSelectionScreen(firstTime: false),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2A3A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            const Icon(Icons.swap_horiz, color: Colors.white38, size: 18),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Switch to Passenger mode',
                style: TextStyle(color: Colors.white54, fontSize: 13),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white24,
              size: 13,
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  final String number;
  final String text;
  const _Step(this.number, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF00C896),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
