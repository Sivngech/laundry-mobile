import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';
import 'package:luandry_app/pages/homeScreen.dart';
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  String? _fullNameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignup() {
    final String name = _fullNameController.text.trim();
    final String email = _emailController.text.trim();
    final String password = _passwordController.text;
    final String confirmPassword = _confirmPasswordController.text;

    setState(() {
      _fullNameError = name.isEmpty ? 'Please enter your full name.' : null;

      if (email.isEmpty) {
        _emailError = 'Please enter your email.';
      } else if (!email.contains('@') || !email.contains('.')) {
        _emailError = 'Please enter a valid email address.';
      } else {
        _emailError = null;
      }

      if (password.isEmpty) {
        _passwordError = 'Please enter a password.';
      } else if (password.length < 8) {
        _passwordError = 'Must be at least 8 characters and strong symbol.';
      } else {
        _passwordError = null;
      }

      if (confirmPassword.isEmpty) {
        _confirmPasswordError = 'Please confirm your password.';
      } else if (confirmPassword != password) {
        _confirmPasswordError = 'Passwords do not match.';
      } else {
        _confirmPasswordError = null;
      }
    });

    final bool isValid =
        _fullNameError == null &&
        _emailError == null &&
        _passwordError == null &&
        _confirmPasswordError == null;

    if (!isValid) return;


    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
      builder: (context) => const HomeScreen(),
     ),
    );

    // TODO: ភ្ជាប់ទៅ screen បន្ទាប់ពេលទិន្នន័យត្រឹមត្រូវ
  }

  void _onLoginTap() {
    // TODO: ភ្ជាប់ទៅទំព័រ Login
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    String? errorText,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleObscure,
    TextInputType keyboardType = TextInputType.text,
    ValueChanged<String>? onChanged,
  }) {
    final bool hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF3F8FC),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: hasError ? Colors.redAccent : const Color(0xFFDCEAF5),
              width: hasError ? 1.3 : 1.0,
            ),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: isPassword ? obscureText : false,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                color: Color(0xFF9FB3C3),
                fontSize: 14,
              ),
              prefixIcon: Icon(
                prefixIcon,
                color: hasError ? Colors.redAccent : AppColors.primary,
                size: 20,
              ),
              suffixIcon: isPassword
                  ? IconButton(
                      onPressed: onToggleObscure,
                      icon: Icon(
                        obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              errorText,
              style: const TextStyle(
                color: Colors.redAccent,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSocialButton({
    required Widget child,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 125,
                  child: CustomPaint(
                    painter: _SignUpTopWavePainter(
                      frontColor: AppColors.gradientStart,
                      backColor: AppColors.waveBack,
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, top: 6),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: AppColors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                children: [
                  const SizedBox(height: 4),
                  Text(
                    'Create Account',
                    textAlign: TextAlign.center,
                    style: AppText.heading.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Enter your Personal Data',
                    textAlign: TextAlign.center,
                    style: AppText.subtitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 22),
                  _buildInputField(
                    controller: _fullNameController,
                    hintText: 'Full Name',
                    prefixIcon: Icons.person_outline,
                    errorText: _fullNameError,
                    onChanged: (_) {
                      if (_fullNameError != null) {
                        setState(() => _fullNameError = null);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildInputField(
                    controller: _emailController,
                    hintText: 'Email',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    errorText: _emailError,
                    onChanged: (_) {
                      if (_emailError != null) {
                        setState(() => _emailError = null);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildInputField(
                    controller: _passwordController,
                    hintText: 'Password',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    obscureText: _obscurePassword,
                    errorText: _passwordError,
                    onToggleObscure: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                    onChanged: (_) {
                      if (_passwordError != null) {
                        setState(() => _passwordError = null);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildInputField(
                    controller: _confirmPasswordController,
                    hintText: 'Confirm Password',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    obscureText: _obscureConfirmPassword,
                    errorText: _confirmPasswordError,
                    onToggleObscure: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                    onChanged: (_) {
                      if (_confirmPasswordError != null) {
                        setState(() => _confirmPasswordError = null);
                      }
                    },
                  ),
                  const SizedBox(height: 22),
                  AppButton(text: 'Sign Up', onPressed: _onSignup),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      Expanded(
                        child: Divider(color: Color(0xFFE2E8F0), thickness: 1),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'OR CONTINUE WITH',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color.fromARGB(255, 127, 144, 168),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: Color(0xFFE2E8F0), thickness: 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialButton(
                        onTap: () {},
                        child: Container(
                          width: 30,
                          height: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1877F2),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: const Text(
                            'f',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              height: 1.05,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 22),
                      _buildSocialButton(
                        onTap: () {},
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CustomPaint(painter: _GoogleLogoPainter()),
                        ),
                      ),
                      const SizedBox(width: 22),
                      _buildSocialButton(
                        onTap: () {},
                        child: const CircleAvatar(
                          radius: 15,
                          backgroundColor: Color(0xFF2AABEE),
                          child: Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Already have an account?',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(255, 15, 15, 15),
                    ),
                  ),
                  const SizedBox(height: 2),
                  GestureDetector(
                    onTap: _onLoginTap,
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  double _degToRad(double deg) => deg * (math.pi / 180.0);

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double strokeWidth = w * 0.20;
    final Rect rect = Rect.fromLTWH(
      strokeWidth / 2 + 1,
      strokeWidth / 2 + 1,
      w - strokeWidth - 2,
      h - strokeWidth - 2,
    );

    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, _degToRad(-135), _degToRad(95), false, paint);

    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, _degToRad(130), _degToRad(90), false, paint);

    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, _degToRad(40), _degToRad(90), false, paint);

    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, _degToRad(-40), _degToRad(80), false, paint);

    final Paint barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(
        w * 0.50,
        h * 0.50 - strokeWidth / 2,
        w * 0.44,
        strokeWidth,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SignUpTopWavePainter extends CustomPainter {
  final Color frontColor;
  final Color backColor;

  const _SignUpTopWavePainter({
    required this.frontColor,
    required this.backColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint backPaint = Paint()..color = backColor;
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
  bool shouldRepaint(covariant _SignUpTopWavePainter oldDelegate) {
    return oldDelegate.frontColor != frontColor ||
        oldDelegate.backColor != backColor;
  }
}
