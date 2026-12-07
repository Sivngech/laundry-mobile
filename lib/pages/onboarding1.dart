import 'package:flutter/material.dart';
import 'package:luandry_app/pages/onboarding2.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  void _goToNextScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const onboarding2()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        // Reusable gradient colors
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.gradientStart,
              AppColors.gradientMiddle,
              AppColors.white,
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Laundry image
                Image.asset(
                  'images/onboarding_logo.png',
                  height: 210,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 28),

                // Main heading
                const Text(
                  'Khmer Laundry Service',
                  textAlign: TextAlign.center,
                  style: AppText.heading,
                ),

                const SizedBox(height: 8),

                // Subtitle
                const Text(
                  'LAUNDRY & EXISTING MANY SERVICES',
                  textAlign: TextAlign.center,
                  style: AppText.subtitle,
                ),

                const Spacer(flex: 2),

                // Reusable Get Started button
                AppButton(text: 'Get Started', onPressed: _goToNextScreen),

                const SizedBox(height: 14),

                // Tap to continue
                GestureDetector(
                  onTap: _goToNextScreen,
                  child: const Text('Tap to continue', style: AppText.caption),
                ),

                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
