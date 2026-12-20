// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'client.dart';
import 'screens/driver_home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/passenger_home_screen.dart';
import 'screens/role_selection_screen.dart';
import 'utils/user_prefs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const RideBridgeApp());
}

class RideBridgeApp extends StatelessWidget {
  const RideBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RideBridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1B2A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00C896),
          secondary: Color(0xFF1565C0),
        ),
      ),
      home: const _Startup(),
    );
  }
}

/// Checks SharedPreferences asynchronously and routes to the right screen.
/// Using a FutureBuilder here (rather than async main) means hot reload
/// works correctly — the widget always re-resolves from stored prefs.
class _Startup extends StatelessWidget {
  const _Startup();

  /// Decides the first screen: onboarding when the user has never
  /// registered, role selection when a registered user has not picked a
  /// role yet, and the role-specific dashboard once a role exists.
  /// Roles can be switched later from the profile screen without creating
  /// another account.
  Future<String?> _resolveRoute() async {
    final userId = await UserPrefs.getUserId();
    if (userId == null) return 'onboarding';

    var role = await UserPrefs.getUserRole();
    if (role == null) {
      try {
        final user = await client.guest.getUserById(userId);
        role = user?.role;
        if (role != null) await UserPrefs.saveRole(role);
      } catch (_) {}
    }
    // Returns 'driver', 'passenger', 'role', or 'onboarding'.
    return role ?? 'role';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _resolveRoute(),
      builder: (context, snap) {
        // Still loading
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            backgroundColor: Color(0xFF0D1B2A),
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF00C896)),
            ),
          );
        }
        switch (snap.data) {
          case 'driver':
            return const DriverHomeScreen();
          case 'passenger':
            return const PassengerHomeScreen();
          case 'role':
            return const RoleSelectionScreen(firstTime: true);
          default:
            return const OnboardingScreen();
        }
      },
    );
  }
}
