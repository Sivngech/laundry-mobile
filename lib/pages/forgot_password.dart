import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:luandry_app/pages/login.dart';
import 'package:luandry_app/theme/app_btn.dart';
import 'package:luandry_app/theme/app_color.dart';
import 'package:luandry_app/theme/app_text.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({
    super.key,
    this.onSendCodeApi,
    this.onVerifyOtpApi,
    this.onResetPasswordApi,
  });

  /// Hook សម្រាប់មិត្តរួមក្រុមភ្ជាប់ API ផ្ញើកូដ (បើ null នឹងដំណើរការ UI ធម្មតា)
  final Future<bool> Function(String email)? onSendCodeApi;

  /// Hook សម្រាប់មិត្តរួមក្រុមភ្ជាប់ API ផ្ទៀងផ្ទាត់ OTP
  final Future<bool> Function(String email, String code)? onVerifyOtpApi;

  /// Hook សម្រាប់មិត្តរួមក្រុមភ្ជាប់ API កំណត់ពាក្យសម្ងាត់ថ្មី
  final Future<bool> Function(String email, String code, String newPassword)?
  onResetPasswordApi;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // 0 = Email, 1 = Verification Code, 2 = Reset Password
  int _step = 0;
  bool _isSubmitting = false;

  // Step 1: Email
  final TextEditingController _emailController = TextEditingController();
  String? _emailError;

  // Step 2: 4-digit OTP
  final List<TextEditingController> _otpControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(4, (_) => FocusNode());
  String? _otpError;
  Timer? _resendTimer;
  int _secondsRemaining = 30;

  // Step 3: Reset Password
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  String? _newPasswordError;
  String? _confirmPasswordError;

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _strongPasswordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$',
  );

  @override
  void dispose() {
    _resendTimer?.cancel();
    _emailController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    setState(() => _secondsRemaining = 30);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  String _currentOtp() => _otpControllers.map((c) => c.text.trim()).join();

  Future<void> _onSendCode() async {
    if (_isSubmitting) return;
    final String email = _emailController.text.trim();

    setState(() {
      if (email.isEmpty) {
        _emailError = 'Please enter your email.';
      } else if (!_emailRegex.hasMatch(email)) {
        _emailError = 'Please enter a valid email address.';
      } else {
        _emailError = null;
      }
    });

    if (_emailError != null) return;

    setState(() => _isSubmitting = true);
    bool ok = true;
    if (widget.onSendCodeApi != null) {
      ok = await widget.onSendCodeApi!(email);
    }
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (!ok) {
      setState(() => _emailError = 'Could not send code. Please try again.');
      return;
    }

    setState(() {
      _step = 1;
      _otpError = null;
    });
    _startResendCountdown();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _otpFocusNodes[0].requestFocus();
    });
  }

  Future<void> _onVerifyOtp() async {
    if (_isSubmitting) return;
    final String code = _currentOtp();

    setState(() {
      if (code.isEmpty) {
        _otpError = 'Please enter the 4-digit verification code.';
      } else if (code.length < 4 || !RegExp(r'^\d{4}$').hasMatch(code)) {
        _otpError = 'Verification code must be 4 digits.';
      } else {
        _otpError = null;
      }
    });

    if (_otpError != null) return;

    setState(() => _isSubmitting = true);
    bool ok = true;
    if (widget.onVerifyOtpApi != null) {
      ok = await widget.onVerifyOtpApi!(_emailController.text.trim(), code);
    }
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (!ok) {
      setState(() => _otpError = 'Invalid verification code.');
      return;
    }

    setState(() {
      _step = 2;
      _newPasswordError = null;
      _confirmPasswordError = null;
    });
  }

  Future<void> _onResendCode() async {
    if (_secondsRemaining > 0 || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    bool ok = true;
    if (widget.onSendCodeApi != null) {
      ok = await widget.onSendCodeApi!(_emailController.text.trim());
    }
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to resend verification code.')),
      );
      return;
    }

    for (final c in _otpControllers) {
      c.clear();
    }
    setState(() => _otpError = null);
    _startResendCountdown();
    _otpFocusNodes[0].requestFocus();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Verification code resent.')));
  }

  Future<void> _onResetPassword() async {
    if (_isSubmitting) return;
    final String password = _newPasswordController.text;
    final String confirm = _confirmPasswordController.text;

    setState(() {
      if (password.isEmpty) {
        _newPasswordError = 'Please create a new password.';
      } else if (!_strongPasswordRegex.hasMatch(password)) {
        _newPasswordError =
            'At least 8 chars with uppercase, lowercase, number & symbol.';
      } else {
        _newPasswordError = null;
      }

      if (confirm.isEmpty) {
        _confirmPasswordError = 'Please re-type your password.';
      } else if (confirm != password) {
        _confirmPasswordError = 'Passwords do not match.';
      } else {
        _confirmPasswordError = null;
      }
    });

    if (_newPasswordError != null || _confirmPasswordError != null) return;

    setState(() => _isSubmitting = true);
    bool ok = true;
    if (widget.onResetPasswordApi != null) {
      ok = await widget.onResetPasswordApi!(
        _emailController.text.trim(),
        _currentOtp(),
        password,
      );
    }
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (!ok) {
      setState(
        () => _confirmPasswordError = 'Unable to reset password. Try again.',
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password reset successfully. Please login.'),
      ),
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  void _onBackPressed() {
    if (_isSubmitting) return;
    if (_step > 0) {
      setState(() => _step--);
    } else {
      Navigator.pop(context);
    }
  }

  void _onLoginTap() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  Widget _buildDecorations() {
    return SizedBox(
      height: 82,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned(
            left: 24,
            bottom: 4,
            child: _CloudShape(width: 66, height: 28),
          ),
          Positioned(
            right: 48,
            top: 24,
            child: _CloudShape(width: 78, height: 32),
          ),
          const Positioned(left: 14, top: 8, child: _HotAirBalloon(size: 38)),
          const Positioned(right: 14, top: 0, child: _HotAirBalloon(size: 52)),
          Positioned(
            left: 118,
            top: 22,
            child: Icon(
              Icons.auto_awesome,
              size: 16,
              color: AppColors.secondary.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    String? helperText,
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
        ] else if (helperText != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              helperText,
              style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStepContent() {
    switch (_step) {
      case 0:
        return Column(
          children: [
            Text(
              'Forgot Password?',
              textAlign: TextAlign.center,
              style: AppText.heading.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              'Enter your Email to receive a verification code.',
              textAlign: TextAlign.center,
              style: AppText.subtitle.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 26),
            _buildInputField(
              controller: _emailController,
              hintText: 'Email',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              errorText: _emailError,
              onChanged: (_) {
                if (_emailError != null) setState(() => _emailError = null);
              },
            ),
            const SizedBox(height: 24),
            AppButton(
              text: _isSubmitting ? 'Sending...' : 'Send Code',
              onPressed: _onSendCode,
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Remember Password? ',
                  style: TextStyle(fontSize: 12, color: Color(0xFF7FA9C4)),
                ),
                InkWell(
                  onTap: _onLoginTap,
                  borderRadius: BorderRadius.circular(4),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

      case 1:
        return Column(
          children: [
            Text(
              'Verification Code',
              textAlign: TextAlign.center,
              style: AppText.heading.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              'We have sent a 4-digit code to your email.',
              textAlign: TextAlign.center,
              style: AppText.subtitle.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) {
                final bool hasError = _otpError != null;
                return SizedBox(
                  width: 60,
                  height: 64,
                  child: KeyboardListener(
                    focusNode: FocusNode(),
                    onKeyEvent: (event) {
                      if (event is KeyDownEvent &&
                          event.logicalKey == LogicalKeyboardKey.backspace &&
                          _otpControllers[index].text.isEmpty &&
                          index > 0) {
                        _otpFocusNodes[index - 1].requestFocus();
                      }
                    },
                    child: TextField(
                      controller: _otpControllers[index],
                      focusNode: _otpFocusNodes[index],
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: AppColors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: hasError
                                ? Colors.redAccent
                                : const Color(0xFF90D0FA),
                            width: 1.3,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: hasError
                                ? Colors.redAccent
                                : AppColors.primary,
                            width: 1.8,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        if (_otpError != null) {
                          setState(() => _otpError = null);
                        }
                        if (value.isNotEmpty && index < 3) {
                          _otpFocusNodes[index + 1].requestFocus();
                        }
                      },
                    ),
                  ),
                );
              }),
            ),
            if (_otpError != null) ...[
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _otpError!,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            AppButton(
              text: _isSubmitting ? 'Verifying...' : 'Verify',
              onPressed: _onVerifyOtp,
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Didn't receive code? ",
                  style: TextStyle(fontSize: 12, color: Color(0xFF7FA9C4)),
                ),
                InkWell(
                  onTap: _secondsRemaining == 0 ? _onResendCode : null,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    child: Text(
                      _secondsRemaining > 0
                          ? 'Resend in ${_secondsRemaining}s'
                          : 'Resend',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _secondsRemaining > 0
                            ? AppColors.secondary
                            : AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

      default:
        return Column(
          children: [
            Text(
              'Reset Your Password',
              textAlign: TextAlign.center,
              style: AppText.heading.copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              'Your new password must be different\nfrom previous used passwords.',
              textAlign: TextAlign.center,
              style: AppText.subtitle.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            _buildInputField(
              controller: _newPasswordController,
              hintText: 'Create Password',
              prefixIcon: Icons.lock_outline,
              helperText: 'Your password must be at least 8 characters',
              errorText: _newPasswordError,
              isPassword: true,
              obscureText: _obscureNewPassword,
              onToggleObscure: () {
                setState(() => _obscureNewPassword = !_obscureNewPassword);
              },
              onChanged: (_) {
                if (_newPasswordError != null) {
                  setState(() => _newPasswordError = null);
                }
              },
            ),
            const SizedBox(height: 14),
            _buildInputField(
              controller: _confirmPasswordController,
              hintText: 'Re-type Password',
              prefixIcon: Icons.lock_outline,
              helperText: 'Your password must be at least 8 characters',
              errorText: _confirmPasswordError,
              isPassword: true,
              obscureText: _obscureConfirmPassword,
              onToggleObscure: () {
                setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                );
              },
              onChanged: (_) {
                if (_confirmPasswordError != null) {
                  setState(() => _confirmPasswordError = null);
                }
              },
            ),
            const SizedBox(height: 24),
            AppButton(
              text: _isSubmitting ? 'Resetting...' : 'Reset Password',
              onPressed: _onResetPassword,
            ),
          ],
        );
    }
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
                    painter: _ForgotTopWavePainter(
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
                      onPressed: _onBackPressed,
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
                  _buildDecorations(),
                  const SizedBox(height: 4),
                  _buildStepContent(),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CloudShape extends StatelessWidget {
  final double width;
  final double height;

  const _CloudShape({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.gradientMiddle,
        borderRadius: BorderRadius.circular(height),
      ),
    );
  }
}

class _HotAirBalloon extends StatelessWidget {
  final double size;

  const _HotAirBalloon({required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size * 1.05,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.secondary, width: 1.6),
          ),
          child: Center(
            child: Container(
              width: size * 0.34,
              height: size * 0.95,
              decoration: BoxDecoration(
                border: Border.symmetric(
                  vertical: BorderSide(
                    color: AppColors.secondary.withValues(alpha: 0.7),
                    width: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Container(
          width: size * 0.28,
          height: size * 0.24,
          decoration: BoxDecoration(
            color: AppColors.gradientMiddle,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: AppColors.secondary, width: 1.2),
          ),
        ),
      ],
    );
  }
}

class _ForgotTopWavePainter extends CustomPainter {
  final Color frontColor;
  final Color backColor;

  const _ForgotTopWavePainter({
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
  bool shouldRepaint(covariant _ForgotTopWavePainter oldDelegate) {
    return oldDelegate.frontColor != frontColor ||
        oldDelegate.backColor != backColor;
  }
}
