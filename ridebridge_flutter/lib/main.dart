// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'client.dart';
import 'screens/home_screen.dart';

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
      home: const HomeScreen(),
    );
  }
}
