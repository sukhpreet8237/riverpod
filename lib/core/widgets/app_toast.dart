import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Single source of truth for in-app feedback toasts — a themed,
/// floating SnackBar with a consistent icon/color per message kind.
class AppToast {
  AppToast._();

  static const errorColor = Color(0xFFD94F4F);

  static void success(BuildContext context, String message) => showRaw(
      ScaffoldMessenger.of(context), message, context.appTheme.sage, Icons.check_circle_rounded);

  static void error(BuildContext context, String message) =>
      showRaw(ScaffoldMessenger.of(context), message, errorColor, Icons.error_outline_rounded);

  static void info(BuildContext context, String message) => showRaw(
      ScaffoldMessenger.of(context), message, context.appTheme.primary, Icons.info_outline_rounded);

  /// For call sites that must resolve the [ScaffoldMessengerState] (and any
  /// theme color) *before* an `await`, to avoid reusing a BuildContext that
  /// may have been deactivated by the time the async gap completes.
  static void showRaw(
    ScaffoldMessengerState messenger,
    String message,
    Color color,
    IconData icon,
  ) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: color,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
