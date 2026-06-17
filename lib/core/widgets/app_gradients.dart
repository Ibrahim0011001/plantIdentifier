import 'package:flutter/material.dart';
import '../widgets/app_colors.dart';

class AppGradients {
  /// Green gradient for login/signup screens
  static const LinearGradient formGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.gradientStart, AppColors.gradientEnd],
  );

  /// Green gradient for splash screen
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
  );

  /// Green vertical gradient
  static const LinearGradient verticalGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xffe9f3e4), Color(0xffd7e8c9)],
  );

  /// Dark gradient
  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xff1a1a1a), Color(0xff2d2d2d)],
  );
}
