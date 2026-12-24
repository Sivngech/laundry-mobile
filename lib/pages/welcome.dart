import 'package:flutter/material.dart';
import 'package:luandry_app/pages/sign_up.dart';
import 'package:luandry_app/pages/login.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _onSignUp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignUpScreen()),
    );
    // TODO: ភ្ជាប់ទៅទំព័រ Create Account (03 Create Account)
  }

  void _onLogin(BuildContext context) {
    // TODO: ភ្ជាប់ទៅទំព័រ Login (04 Login)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top wave ២ ស្រទាប់
          SizedBox(
            width: double.infinity,
            height: 125,
            child: CustomPaint(
              painter: _TopWavePainter(frontColor: AppColors.gradientStart),
            ),
          ),

          Expanded(
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 1),

                    // ចំណងជើង Welcome!
                    Text(
                      'Welcome!',
                      textAlign: TextAlign.center,
                      style: AppText.heading.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // អក្សររង
                    Text(
                      'Find the things that you love!',
                      textAlign: TextAlign.center,
                      style: AppText.subtitle.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),

                    const Spacer(flex: 2),

                    // រូបភាព illustration (កែឈ្មោះ file ឱ្យត្រូវនឹងរូបក្នុង folder images/)
                    Image.asset(
                      'images/people.png',
                      height: 205,
                      fit: BoxFit.contain,
                    ),

                    const Spacer(flex: 2),

                    // ប៊ូតុង Sign Up
                    AppButton(
                      text: 'Sign Up',
                      onPressed: () => _onSignUp(context),
                    ),

                    const SizedBox(height: 14),

                    // ប៊ូតុង Login
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () => _onLogin(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopWavePainter extends CustomPainter {
  final Color frontColor;

  const _TopWavePainter({required this.frontColor});

  @override
  void paint(Canvas canvas, Size size) {
    // ស្រទាប់ទី ២ (ខាងក្រោម ប្រើ AppColors.waveBack ផ្ទាល់)
    final Paint backPaint = Paint()..color = AppColors.waveBack;
    final Path backPath = Path()
      ..lineTo(0, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height * 1.02,
        size.width * 0.56,
        size.height * 0.74,
      )
      ..quadraticBezierTo(
        size.width * 0.80,
        size.height * 0.50,
        size.width,
        size.height * 0.80,
      )
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(backPath, backPaint);

    // ស្រទាប់ទី ១ (ខាងលើ ពណ៌ខៀវភ្លឺ)
    final Paint frontPaint = Paint()..color = frontColor;
    final Path frontPath = Path()
      ..lineTo(0, size.height * 0.62)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.90,
        size.width * 0.52,
        size.height * 0.64,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.38,
        size.width,
        size.height * 0.68,
      )
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(frontPath, frontPaint);
  }

  @override
  bool shouldRepaint(covariant _TopWavePainter oldDelegate) {
    return oldDelegate.frontColor != frontColor;
  }
}
