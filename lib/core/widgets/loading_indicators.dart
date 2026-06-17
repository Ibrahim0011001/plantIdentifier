import 'package:flutter/material.dart';
import '../widgets/app_colors.dart';

class AppLoadingIndicators {
  /// Circular loading indicator with app primary color
  static Widget circularProgress({Color? color}) {
    return CircularProgressIndicator(
      color: color ?? AppColors.primaryGreen,
      strokeWidth: 2,
    );
  }

  /// Circular loading indicator centered
  static Widget centeredCircularProgress({Color? color}) {
    return Center(
      child: circularProgress(color: color),
    );
  }

  /// Loading overlay widget
  static Widget loadingOverlay({
    required bool isLoading,
    required Widget child,
    Color? backgroundColor,
  }) {
    if (!isLoading) return child;

    return Stack(
      children: [
        child,
        Container(
          color: backgroundColor ?? Colors.black.withOpacity(0.3),
          child: Center(
            child: circularProgress(),
          ),
        ),
      ],
    );
  }

  /// Button loading state - shows spinner or text
  static Widget buttonLoadingState({
    required bool isLoading,
    required String label,
    TextStyle? textStyle,
  }) {
    if (isLoading) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: circularProgress(color: Colors.white),
          ),
          const SizedBox(width: 8),
          Text('Loading...', style: textStyle),
        ],
      );
    }
    return Text(label, style: textStyle);
  }

  /// Shimmer effect placeholder
  static Widget shimmerPlaceholder({
    required double width,
    required double height,
    BorderRadius? borderRadius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
    );
  }
}
