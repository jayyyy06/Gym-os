import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const GymOS());
}

class GymOS extends StatelessWidget {
  const GymOS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GymOS',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}