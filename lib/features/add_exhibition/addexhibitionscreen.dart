import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthFormContainer.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/StepOneBasicInformation.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_viewmodel.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/app_step_indicator.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/step_five_preview.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/step_four_organiser.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/step_three_details.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/steptwomediaupload.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/location_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';

class AddExhibitionScreen extends ConsumerStatefulWidget {
  final bool isEdit;
  final String? exhibitionId;

  const AddExhibitionScreen({
    super.key,
    this.isEdit = false,
    this.exhibitionId,
  });

  @override
  ConsumerState<AddExhibitionScreen> createState() =>
      _AddExhibitionScreenState();

}

class _AddExhibitionScreenState extends ConsumerState<AddExhibitionScreen> {

  @override

  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final vm = ref.read(addExhibitionViewModelProvider.notifier);

      if (widget.isEdit) {
        await vm.loadForEdit(widget.exhibitionId!);
      } else {
        vm.reset();
      }
    });
  }
  Widget build(BuildContext context) {

    final state=ref.watch(addExhibitionViewModelProvider,);

    final loginState = ref.watch(loginViewModelProvider);

    final theme = context.appTheme;

    return ProviderScope(
      // Fresh, screen-scoped country/state/city selection so this form
      // never inherits (or leaks into) the global location filter's state.
      overrides: [
        locationProvider.overrideWith(
          (ref) => LocationViewModel(ref.read(locationRepositoryProvider)),
        ),
      ],
      child: Scaffold(

      backgroundColor:
      theme.bg,

      appBar: AppBar(
        backgroundColor: theme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: theme.textMain),
        shape: Border(bottom: BorderSide(color: theme.border, width: .8)),
        title: Text(
          widget.isEdit
              ? "Edit Exhibition"
              : "Add Exhibition",
          style: TextStyle(
            color: theme.textMain,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body:Padding(

        padding:EdgeInsets.fromLTRB(
          20.w,
          20.w,
          20.w,
          20.w + MediaQuery.of(context).padding.bottom,
        ),

        child:Column(

          children:[

            Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(

                  widget.isEdit
                      ? "Update Exhibition"
                      : "Create Exhibition",

                  style: TextStyle(

                    fontSize: 26.sp,

                    fontWeight: FontWeight.bold,

                    color: theme.primaryAccent,

                  ),

                ),

                SizedBox(height: 6.h),

                Text(

                  "Fill all required details to publish your exhibition.",

                  style: TextStyle(

                    fontSize: 13.sp,

                    color: theme.textSecondary,

                  ),

                ),

                SizedBox(height: 28.h),

                AppStepIndicator(

                  currentStep: state.currentStep,

                ),

              ],

            ),

            SizedBox(height:24),

            Expanded(
              child: AuthFormContainer(
                child: Builder(
                  builder: (_) {
                    switch (state.currentStep) {
                      case 0:
                        return const StepOneBasicInformation();

                      case 1:
                        return const StepTwoMediaUpload();

                      case 2:
                        return const StepThreeDetails();

                      case 3:
                        return const StepFourOrganiser();

                      case 4:
                        return const StepFivePreview();

                      default:
                        return const SizedBox();
                    }
                  },
                ),
              ),
            ),

            SizedBox(height: 20.h),

            Row(
              children: [

                if (state.currentStep != 0)
                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: OutlinedButton(
                        onPressed: () {
                          ref
                              .read(addExhibitionViewModelProvider.notifier)
                              .previousStep();
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: theme.primaryAccent, width: 1.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Text(
                          "Previous",
                          style: TextStyle(
                            color: theme.primaryAccent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                if (state.currentStep != 0)
                  SizedBox(width: 15.w),

                Expanded(
                  child: PrimaryButton(
                    isLoading: state.isLoading,
                    title: state.currentStep == 4
                        ? (widget.isEdit ? "Update" : "Submit")
                        : "Next",
                    onTap: () async {

                      final vm = ref.read(addExhibitionViewModelProvider.notifier);

                      String? validationError;
                      switch (state.currentStep) {
                        case 0:
                          validationError = vm.validateStepOne();
                          break;
                        case 1:
                          validationError = vm.validateStepTwo();
                          break;
                        case 2:
                          validationError = vm.validateStepThree();
                          break;
                      }

                      if (validationError != null) {
                        AppToast.error(context, validationError);
                        return;
                      }

                      if (state.currentStep != 4) {

                        vm.nextStep();

                      } else {

                        final success = await vm.submitExhibition(
                          token: loginState.token!,
                        );

                        if (!context.mounted) return;

                        if (success) {

                          AppToast.success(
                            context,
                            widget.isEdit
                                ? "Exhibition Updated Successfully"
                                : "Exhibition Added Successfully",
                          );

                          Navigator.pop(context);
                        } else {

                          AppToast.error(
                            context,
                            ref.read(addExhibitionViewModelProvider).errorMessage ??
                                "Failed to submit exhibition",
                          );
                        }
                      }
                    },
                  ),
                ),
              ],
            ),

          ],

        ),

      ),

      ),
    );

  }


}