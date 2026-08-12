import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/widgets/app_text_field.dart';
import 'package:riverpod_sm_practise/core/widgets/premium_detail_widgets.dart';
import 'package:riverpod_sm_practise/core/widgets/searchable_dropdown.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/model/location_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/location_viewmodel.dart';

import '../../../core/theme/app_colors.dart';

class StepOneBasicInformation extends ConsumerStatefulWidget {
  const StepOneBasicInformation({super.key});

  @override
  ConsumerState<StepOneBasicInformation> createState() =>
      _StepOneBasicInformationState();
}

class _StepOneBasicInformationState
    extends ConsumerState<StepOneBasicInformation> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = ref.read(addExhibitionViewModelProvider.notifier);
      ref.read(locationProvider.notifier).selectByNames(
        country: viewModel.countryController.text,
        state: viewModel.stateController.text,
        city: viewModel.cityController.text,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel =
    ref.read(addExhibitionViewModelProvider.notifier);
    final locationState = ref.watch(locationProvider);
    final locationVm = ref.read(locationProvider.notifier);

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

          _DropdownLabel("Country"),
          SearchableDropdown<Country>(
            value: locationState.selectedCountry,
            hint: "Select country",
            searchHint: "Search country...",
            items: locationState.countries,
            labelBuilder: (c) => c.name,
            onChanged: (v) {
              if (v == null) return;
              locationVm.selectCountry(v);
              viewModel.countryController.text = v.name;
              viewModel.stateController.clear();
              viewModel.cityController.clear();
            },
          ),

          SizedBox(height: 16.h),

          _DropdownLabel("State"),
          SearchableDropdown<StateModel>(
            value: locationState.selectedState,
            hint: "Select state",
            searchHint: "Search state...",
            items: locationState.states,
            enabled: locationState.selectedCountry != null,
            labelBuilder: (s) => s.name,
            onChanged: (v) {
              if (v == null) return;
              locationVm.selectState(v);
              viewModel.stateController.text = v.name;
              viewModel.cityController.clear();
            },
          ),

          SizedBox(height: 16.h),

          _DropdownLabel("City"),
          SearchableDropdown<City>(
            value: locationState.selectedCity,
            hint: "Select city",
            searchHint: "Search city...",
            items: locationState.cities,
            enabled: locationState.selectedState != null,
            labelBuilder: (c) => c.name,
            onChanged: (v) {
              if (v == null) return;
              locationVm.selectCity(v);
              viewModel.cityController.text = v.name;
            },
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

class _DropdownLabel extends StatelessWidget {
  final String text;
  const _DropdownLabel(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.only(bottom: 7.h, left: 2.w),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5.sp,
          color: theme.textSecondary,
        ),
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