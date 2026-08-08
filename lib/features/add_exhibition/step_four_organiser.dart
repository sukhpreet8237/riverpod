import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/premium_detail_widgets.dart';
import 'add_exhibition_viewmodel.dart';

class StepFourOrganiser extends ConsumerWidget {
  const StepFourOrganiser({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(addExhibitionViewModelProvider.notifier);
    final theme = context.appTheme;
    print("STEP FOUR BUILD");



    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Organiser Information",
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: theme.primaryAccent,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            "Tell visitors about your organisation and why they should attend your exhibition.",
            style: TextStyle(
              fontSize: 14.sp,
              color: theme.textSecondary,
            ),
          ),

          SizedBox(height: 22.h),

          const PremiumSectionHeader(
            icon: Icons.business_rounded,
            title: "About the Organiser",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: vm.aboutOrganiserController,
            label: "About Organiser",
            hint: "Describe your organisation",
            icon: Icons.business_outlined,
            maxLines: 6,
          ),

          SizedBox(height: 18.h),

          AppTextField(
            controller: vm.whyExhibitController,
            label: "Why Exhibit?",
            hint: "Why should companies exhibit?",
            icon: Icons.workspace_premium_outlined,
            maxLines: 5,
          ),

          SizedBox(height: 18.h),

          AppTextField(
            controller: vm.whyVisitController,
            label: "Why Visit?",
            hint: "Why should visitors attend?",
            icon: Icons.travel_explore_outlined,
            maxLines: 5,
          ),

          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}