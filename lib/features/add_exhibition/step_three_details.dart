import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/premium_detail_widgets.dart';
import 'add_exhibition_viewmodel.dart';

class StepThreeDetails extends ConsumerWidget {
  const StepThreeDetails({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(addExhibitionViewModelProvider.notifier);
    final theme = context.appTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Exhibition Details",
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: theme.primaryAccent,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            "Provide detailed information about your exhibition.",
            style: TextStyle(
              color: theme.textSecondary,
            ),
          ),

          SizedBox(height: 22.h),

          const PremiumSectionHeader(
            icon: Icons.description_rounded,
            title: "Description",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: vm.aboutExhibitionController,
            label: "About Exhibition",
            hint: "Describe your exhibition",
            icon: Icons.description_outlined,
            maxLines: 6,
          ),

          SizedBox(height: 26.h),

          const PremiumSectionHeader(
            icon: Icons.groups_rounded,
            title: "Program",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: vm.speakersController,
            label: "Speakers",
            hint: "Key speakers",
            icon: Icons.record_voice_over_outlined,
            maxLines: 3,
          ),

          SizedBox(height: 18.h),

          AppTextField(
            controller: vm.sessionController,
            label: "Sessions",
            hint: "Conference sessions",
            icon: Icons.groups_outlined,
            maxLines: 3,
          ),

          SizedBox(height: 26.h),

          const PremiumSectionHeader(
            icon: Icons.handshake_rounded,
            title: "Partnerships",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: vm.sponsorController,
            label: "Sponsors",
            hint: "Sponsors",
            icon: Icons.handshake_outlined,
            maxLines: 3,
          ),

          SizedBox(height: 18.h),

          AppTextField(
            controller: vm.partnersController,
            label: "Partners",
            hint: "Partners",
            icon: Icons.people_outline,
            maxLines: 3,
          ),

          SizedBox(height: 26.h),

          const PremiumSectionHeader(
            icon: Icons.gavel_rounded,
            title: "Policies",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: vm.privacyPolicyController,
            label: "Privacy Policy",
            hint: "Privacy policy",
            icon: Icons.privacy_tip_outlined,
            maxLines: 5,
          ),

          SizedBox(height: 18.h),

          AppTextField(
            controller: vm.termsController,
            label: "Terms of Service",
            hint: "Terms & Conditions",
            icon: Icons.gavel_outlined,
            maxLines: 5,
          ),

          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}