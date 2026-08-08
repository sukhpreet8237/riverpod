import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/widgets/app_text_field.dart';
import 'package:riverpod_sm_practise/core/widgets/premium_detail_widgets.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_viewmodel.dart';

import '../../../core/theme/app_colors.dart';

class StepOneBasicInformation extends ConsumerWidget {
  const StepOneBasicInformation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel =
    ref.read(addExhibitionViewModelProvider.notifier);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PremiumSectionHeader(
            icon: Icons.business_center_rounded,
            title: "Exhibition Details",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: viewModel.exhibitionNameController,
            label: "Exhibition Name",
            hint: "Enter exhibition name",
            icon: Icons.business_center_outlined,
          ),

          SizedBox(height: 16.h),

          _Field(
            controller: viewModel.categoryController,
            label: "Category",
            icon: Icons.category_outlined,
          ),

          SizedBox(height: 26.h),

          const PremiumSectionHeader(
            icon: Icons.location_on_rounded,
            title: "Location",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: viewModel.venueController,
            label: "Venue",
            hint: "Enter venue",
            icon: Icons.location_on_outlined,
          ),

          SizedBox(height: 16.h),

          _Field(
            controller: viewModel.countryController,
            label: "Country",
            icon: Icons.public_outlined,
          ),

          SizedBox(height: 16.h),

          _Field(
            controller: viewModel.stateController,
            label: "State",
            icon: Icons.map_outlined,
          ),

          SizedBox(height: 16.h),

          _Field(
            controller: viewModel.cityController,
            label: "City",
            icon: Icons.location_city_outlined,
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: viewModel.addressController,
            label: "Address",
            hint: "Enter address",
            icon: Icons.home_work_outlined,
            maxLines: 3,
          ),

          SizedBox(height: 26.h),

          const PremiumSectionHeader(
            icon: Icons.event_available_rounded,
            title: "Schedule & Contact",
          ),

          SizedBox(height: 16.h),

          AppTextField(
            controller: viewModel.emailController,
            label: "Email",
            hint: "Enter email",
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),

          SizedBox(height: 16.h),

          Row(
            children: [
              Expanded(
                child: _DateField(
                  title: "Start Date",
                  isStart: true,
                ),
              ),

              SizedBox(width: 15.w),

              Expanded(
                child: _DateField(
                  title: "End Date",
                  isStart: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData? icon;
  final int maxLines;
  final TextInputType keyboardType;

  const _Field({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textInputAction: TextInputAction.next,
      style: TextStyle(color: theme.textMain),
      decoration: InputDecoration(
        labelText: label,

        labelStyle: TextStyle(
          color: theme.textSecondary,
          fontSize: 14.sp,
        ),

        prefixIcon: icon != null
            ? Icon(icon, color: theme.textSecondary, size: 20)
            : null,

        filled: true,
        fillColor: theme.surface,

        contentPadding: EdgeInsets.symmetric(
          horizontal: 18.w,
          vertical: 16.h,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: theme.border,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: theme.primaryAccent,
            width: 1.5,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}

class _DateField extends ConsumerWidget {
  final String title;
  final bool isStart;

  const _DateField({
    required this.title,
    required this.isStart,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;
    final vm = ref.read(addExhibitionViewModelProvider.notifier);

    return TextFormField(
      controller: isStart
          ? vm.startDateController
          : vm.endDateController,
      readOnly: true,
      onTap: () {
        vm.pickDate(
          context: context,
          isStartDate: isStart,
        );
      },
      style: TextStyle(color: theme.textMain),
      decoration: InputDecoration(
        labelText: title,
        labelStyle: TextStyle(color: theme.textSecondary, fontSize: 14.sp),
        suffixIcon: Icon(Icons.calendar_today, color: theme.textSecondary),
        filled: true,
        fillColor: theme.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: theme.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: theme.primaryAccent, width: 1.5),
        ),
      ),
    );
  }
}