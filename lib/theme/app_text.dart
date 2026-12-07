import 'package:flutter/material.dart';

import 'app_color.dart';

class AppText {
  // Main heading
  static const TextStyle heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  // Subtitle
  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 1,
    color: Color.fromARGB(255, 111, 150, 174),
  );

  // Button text
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  // Small text
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    color: AppColors.textPrimary,
  );
}
