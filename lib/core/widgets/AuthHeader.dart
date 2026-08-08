import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onBack;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        if (onBack != null)
          GestureDetector(
            onTap: onBack,
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: theme.primaryAccent,
            ),
          ),

        SizedBox(height: 32.h),

        Text(
          title,
          style: TextStyle(
            fontSize: 32.sp,
            fontWeight: FontWeight.w700,
            color: theme.textMain,
            letterSpacing: -0.5,
          ),
        ),

        SizedBox(height: 8.h),

        Text(
          subtitle,
          style: TextStyle(
            fontSize: 15.sp,
            color: theme.textMain.withOpacity(0.6),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}