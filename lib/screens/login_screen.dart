import 'package:flutter/material.dart';
import 'package:gmy_os/screens/dashboard_screen.dart';

import '../theme/app_buttons.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/custom_textfield.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary,
              AppColors.primaryLight,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.fitness_center,
                    color: Colors.white,
                    size: 60,
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                Text(
                  "GymOS",
                  style: AppTextStyles.pageTitle.copyWith(
                    color: Colors.white,
                    fontSize: 40,
                  ),
                ),

                const SizedBox(height: AppSpacing.sm),

                Text(
                  "Train Smarter",
                  style: AppTextStyles.subHeading.copyWith(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: AppSpacing.xxl),

                const CustomTextField(
                  hint: "Email",
                  icon: Icons.email,
                ),

                const SizedBox(height: AppSpacing.md),

                const CustomTextField(
                  hint: "Password",
                  icon: Icons.lock,
                  obscure: true,
                ),

                const SizedBox(height: AppSpacing.lg),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: AppButtons.secondary,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "LOGIN",
                      style: AppTextStyles.button,
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Create Account",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}