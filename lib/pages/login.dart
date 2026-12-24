import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:luandry_app/pages/homeScreen.dart';
import 'package:luandry_app/pages/sign_up.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text;

    setState(() {
      if (email.isEmpty) {
        _emailError = 'Please enter your email.';
      } else if (!email.contains('@') || !email.contains('.')) {
        _emailError = 'Please enter a valid email address.';
      } else {
        _emailError = null;
      }

      if (password.isEmpty) {
        _passwordError = 'Please enter your password.';
      } else if (password.length < 8) {
        _passwordError = 'Must be at least 8 characters and strong symbol.';
      } else {
        _passwordError = null;
      }
    });

    final bool isValid = _emailError == null && _passwordError == null;
    if (!isValid) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  void _onForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Forgot password flow coming soon.')),
    );
  }

  void _onGoogleSignIn() {
    // TODO: ភ្ជាប់ Google Sign-In (google_sign_in / Firebase Auth)
  }

  void _onSignUpTap() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignUpScreen()),
    );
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
                    painter: _LoginTopWavePainter(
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
                  const SizedBox(height: 8),
                  Text(
                    'Welcome Back!',
                    textAlign: TextAlign.center,
                    style: AppText.heading.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Login to your account',
                    textAlign: TextAlign.center,
                    style: AppText.subtitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 26),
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
                  const SizedBox(height: 14),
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
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: _onForgotPassword,
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppButton(text: 'Login', onPressed: _onLogin),
                  const SizedBox(height: 22),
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

                  // ប៊ូតុង Continue with Google តែមួយ
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: _onGoogleSignIn,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: const Color(0xFF1E293B),
                        side: const BorderSide(color: Color(0xFFDCEAF5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: CustomPaint(painter: _GoogleLogoPainter()),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Continue with Google',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(255, 15, 15, 15),
                    ),
                  ),
                  const SizedBox(height: 2),
                  GestureDetector(
                    onTap: _onSignUpTap,
                    child: const Text(
                      'Sign Up',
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

  Path _sectorPath({
    required Offset center,
    required double outerRadius,
    required double innerRadius,
    required double startDeg,
    required double sweepDeg,
  }) {
    final Rect outerRect = Rect.fromCircle(center: center, radius: outerRadius);
    final Rect innerRect = Rect.fromCircle(center: center, radius: innerRadius);

    final Path outerArc = Path()
      ..moveTo(center.dx, center.dy)
      ..arcTo(outerRect, _degToRad(startDeg), _degToRad(sweepDeg), false)
      ..close();

    final Path hole = Path()..addOval(innerRect);
    return Path.combine(PathOperation.difference, outerArc, hole);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Offset center = Offset(w / 2, h / 2);
    final double outerRadius = math.min(w, h) * 0.48;
    final double innerRadius = math.min(w, h) * 0.27;

    canvas.drawPath(
      _sectorPath(
        center: center,
        outerRadius: outerRadius,
        innerRadius: innerRadius,
        startDeg: -152,
        sweepDeg: 108,
      ),
      Paint()..color = const Color(0xFFEA4335),
    );

    canvas.drawPath(
      _sectorPath(
        center: center,
        outerRadius: outerRadius,
        innerRadius: innerRadius,
        startDeg: 128,
        sweepDeg: 92,
      ),
      Paint()..color = const Color(0xFFFBBC05),
    );

    canvas.drawPath(
      _sectorPath(
        center: center,
        outerRadius: outerRadius,
        innerRadius: innerRadius,
        startDeg: 40,
        sweepDeg: 88,
      ),
      Paint()..color = const Color(0xFF34A853),
    );

    canvas.drawPath(
      _sectorPath(
        center: center,
        outerRadius: outerRadius,
        innerRadius: innerRadius,
        startDeg: -10,
        sweepDeg: 50,
      ),
      Paint()..color = const Color(0xFF4285F4),
    );

    final double barHeight = (outerRadius - innerRadius) * 0.96;
    final double barTop = center.dy - barHeight * 0.14;
    final Rect barRect = Rect.fromLTWH(
      center.dx - innerRadius * 0.05,
      barTop,
      outerRadius + innerRadius * 0.05,
      barHeight,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        barRect,
        topRight: const Radius.circular(2.0),
        bottomRight: const Radius.circular(2.0),
      ),
      Paint()..color = const Color(0xFF4285F4),
    );

    final Path topCut = Path()
      ..moveTo(center.dx + outerRadius * 0.52, barTop - 1)
      ..lineTo(center.dx + outerRadius + 1, barTop - 1)
      ..lineTo(center.dx + outerRadius + 1, barTop + barHeight * 0.34)
      ..close();
    canvas.drawPath(topCut, Paint()..color = AppColors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LoginTopWavePainter extends CustomPainter {
  final Color frontColor;
  final Color backColor;

  const _LoginTopWavePainter({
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
  bool shouldRepaint(covariant _LoginTopWavePainter oldDelegate) {
    return oldDelegate.frontColor != frontColor ||
        oldDelegate.backColor != backColor;
  }
}
