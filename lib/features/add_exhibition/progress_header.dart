import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/theme/app_colors.dart';

class ProgressHeader extends StatelessWidget {

  final int currentStep;

  const ProgressHeader({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {

    final theme = context.appTheme;

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Text(
          "Add Exhibition",
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.w800,
            color: theme.primaryAccent,
          ),
        ),

        SizedBox(height: 6.h),

        Text(
          "Step ${currentStep+1} of 5",
          style: TextStyle(
            color: theme.textSecondary,
            fontSize: 13.sp,
          ),
        ),

        SizedBox(height: 18.h),

        ClipRRect(

          borderRadius:
          BorderRadius.circular(20),

          child: LinearProgressIndicator(

            value: (currentStep+1)/5,

            minHeight: 7.h,

            backgroundColor:
            theme.border,

            valueColor:
            AlwaysStoppedAnimation(
              theme.accentGold,
            ),

          ),

        ),
      ],
    );
  }
}