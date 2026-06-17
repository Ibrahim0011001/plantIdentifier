import 'package:flutter/material.dart';

/// Show a snackbar with message and color
void showAppSnackBar(
  BuildContext context, {
  required String message,
  Color backgroundColor = Colors.green,
  SnackBarBehavior behavior = SnackBarBehavior.floating,
  Duration duration = const Duration(seconds: 3),
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      behavior: behavior,
      duration: duration,
      margin: behavior == SnackBarBehavior.floating
          ? const EdgeInsets.all(10)
          : null,
      shape: behavior == SnackBarBehavior.floating
          ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
          : null,
    ),
  );
}

/// Show success snackbar
void showSuccessSnackBar(BuildContext context, String message) {
  showAppSnackBar(context, message: message, backgroundColor: Colors.green);
}

/// Show error snackbar
void showErrorSnackBar(BuildContext context, String message) {
  showAppSnackBar(context, message: message, backgroundColor: Colors.redAccent);
}

/// Show warning snackbar
void showWarningSnackBar(BuildContext context, String message) {
  showAppSnackBar(context, message: message, backgroundColor: Colors.orange);
}

/// Show info snackbar
void showInfoSnackBar(BuildContext context, String message) {
  showAppSnackBar(context, message: message, backgroundColor: Colors.blue);
}
