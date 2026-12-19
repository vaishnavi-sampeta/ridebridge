// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'client.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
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

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int?>(
      future: UserPrefs.getUserId(),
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
        // Registered → Home; not registered → Onboarding
        if (snap.data != null) {
          return const HomeScreen();
        }
        return const OnboardingScreen();
      },
    );
  }
}
