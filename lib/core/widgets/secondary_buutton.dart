import 'package:flutter/material.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';

class SecondaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const SecondaryButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(
            color: AppThemeColors.primary,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            color: AppThemeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}