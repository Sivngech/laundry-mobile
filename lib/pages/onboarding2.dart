import 'package:flutter/material.dart';
import 'package:luandry_app/pages/onboarding3.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class onboarding2 extends StatefulWidget {
  const onboarding2({super.key});

  @override
  State<onboarding2> createState() => _Onboarding2State();
}

class _Onboarding2State extends State<onboarding2> {
  // 0 = dot ទី១ (active), 1 = dot ទី២, 2 = dot ទី៣
  int _activeIndex = 0;

  void _onSkip() {
    // TODO: ភ្ជាប់ទៅទំព័រមេ ឬទំព័របន្ទាប់ពេលចុច Skip
  }

  void _onNext() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Onboarding3(),
        // ) {
        //   if (_activeIndex < 2) {
        //     _activeIndex++;
        //   } else {
        //     // TODO: ភ្ជាប់ទៅទំព័របន្ទាប់ពេលចប់ slide
        //   }
      ),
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

                // រូបម៉ាស៊ីនបោកខោអាវ និងកន្ត្រក
                Image.asset(
                  'images/machine.png',
                  height: 190,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 28),

                // ចំណងជើង
                const Text(
                  'Choose Your Service',
                  textAlign: TextAlign.center,
                  style: AppText.heading,
                ),

                const SizedBox(height: 10),

                // អក្សររង
                const Text(
                  'Select from Wash & Fold, Dry Cleaning, or Ironing.',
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

                // ប៊ូតុង Skip និង Next
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _onSkip,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF90D0FA),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _onNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0A93D5),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
