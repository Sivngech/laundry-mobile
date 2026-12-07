import 'package:flutter/material.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _onSignUp(BuildContext context) {
    // TODO: ភ្ជាប់ទៅទំព័រ Create Account (03 Create Account)
  }

  void _onLogin(BuildContext context) {
    // TODO: ភ្ជាប់ទៅទំព័រ Login (04 Login)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // រលកពណ៌ខៀវនៅផ្នែកខាងលើដូចក្នុង design
          SizedBox(
            width: double.infinity,
            height: 110,
            child: CustomPaint(
              painter: _TopWavePainter(color: AppColors.gradientStart),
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
                    const Text(
                      'Welcome!',
                      textAlign: TextAlign.center,
                      style: AppText.heading,
                    ),

                    const SizedBox(height: 6),

                    // អក្សររង
                    const Text(
                      'Find the things that you love!',
                      textAlign: TextAlign.center,
                      style: AppText.subtitle,
                    ),

                    const Spacer(flex: 2),

                    // រូបភាព illustration (កែឈ្មោះ file ឱ្យត្រូវនឹងរូបក្នុង folder images/)
                    Image.asset(
                      'images/people.png',
                      height: 205,
                      fit: BoxFit.contain,
                    ),

                    const Spacer(flex: 2),

                    // ប៊ូតុង Sign Up (ប្រើ AppButton ដែលមានស្រាប់)
                    AppButton(
                      text: 'Sign Up',
                      onPressed: () => _onSignUp(context),
                    ),

                    const SizedBox(height: 14),

                    // ប៊ូតុង Login (outlined ពណ៌ខៀវដូចក្នុង design)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () => _onLogin(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF0A93D5),
                          side: const BorderSide(
                            color: Color(0xFF0A93D5),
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
  final Color color;

  const _TopWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;

    final Path path = Path()
      ..lineTo(0, size.height * 0.65)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.95,
        size.width * 0.52,
        size.height * 0.68,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.42,
        size.width,
        size.height * 0.72,
      )
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _TopWavePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
