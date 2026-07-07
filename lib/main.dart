import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'providers/workout_provider.dart';
import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
  MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => WorkoutProvider(),
      ),
      ChangeNotifierProvider(
        create: (_) => UserProvider(),
      ),
    ],
    child: const GymOS(),
  ),
);
}

class GymOS extends StatelessWidget {
  const GymOS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GymOS',
      theme: AppTheme.darkTheme,
      home: const LoginScreen(),
    );
  }
}