import 'package:flutter/material.dart';
import 'package:luandry_app/pages/welcome.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class Onboarding4 extends StatefulWidget {
  const Onboarding4({super.key});

  @override
  State<Onboarding4> createState() => _Onboarding4State();
}

class _Onboarding4State extends State<Onboarding4> {
  // Dot ទី ៣ (index = 2) active ដូចក្នុងរូប design
  final int _activeIndex = 2;

  void _onStartUsingApp() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
    );
  }

  Widget _buildDot(int index) {
    final bool isActive = index == _activeIndex;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.gradientStart : const Color(0xFFB8C4CE),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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

                // រូបទូរសព្ទ Real-Time Tracking (កែឈ្មោះ file ឱ្យត្រូវនឹងរូបក្នុង folder images/)
                Image.asset(
                  'images/location.png',
                  height: 195,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 28),

                // ចំណងជើង
                const Text(
                  'Real-Time Tracking',
                  textAlign: TextAlign.center,
                  style: AppText.heading,
                ),

                const SizedBox(height: 10),

                // អក្សររង
                const Text(
                  'Monitor your laundry’s progress from pickup to delivery.',
                  textAlign: TextAlign.center,
                  style: AppText.subtitle,
                ),

                const SizedBox(height: 28),

                // Page indicator dots (៣ គ្រាប់)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) => _buildDot(index)),
                ),

                const Spacer(flex: 2),

                // ប៊ូតុង Start Using Our App (ប្រើ AppButton ដែលមានស្រាប់)
                AppButton(
                  text: 'Start Using Our App',
                  onPressed: _onStartUsingApp,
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
