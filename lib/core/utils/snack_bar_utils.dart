import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class SnackBarUtils {
  SnackBarUtils._();

  static void show(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.black87,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.black),
        ),
        duration: duration,
        backgroundColor: backgroundColor,
      ),
    );
  }

  static void showSuccess(BuildContext context, String message) {
    show(context, message: message, backgroundColor: AppColors.yellow);
  }

  static void showError(BuildContext context, String message) {
    show(context, message: message, backgroundColor: AppColors.yellow);
  }

  static void showWarning(BuildContext context, String message) {
    show(context, message: message, backgroundColor: AppColors.yellow);
  }
}
