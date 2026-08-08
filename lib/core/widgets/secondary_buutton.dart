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
    final theme = context.appTheme;
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: theme.primaryAccent,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: theme.primaryAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}