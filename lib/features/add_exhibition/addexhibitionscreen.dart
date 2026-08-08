import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/StepOneBasicInformation.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_viewmodel.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/app_step_indicator.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/progress_header.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/step_five_preview.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/step_four_organiser.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/step_three_details.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/steptwomediaupload.dart';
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

    return Scaffold(

      backgroundColor:
      theme.bg,

      appBar:AppBar(

        title: Text(
          widget.isEdit
              ? "Edit Exhibition"
              : "Add Exhibition",
        ),

      ),

      body:Padding(

        padding:EdgeInsets.all(20.w),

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

                    color: theme.primary,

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

            SizedBox(height:30),

            //
            // Expanded(
            //   child: SingleChildScrollView(
            //     child: IndexedStack(
            //       index: state.currentStep,
            //       children: [
            //         StepOneBasicInformation(),
            //         StepTwoMediaUpload(),
            //         StepThreeDetails(),
            //         StepFourOrganiser(),
            //         StepFivePreview(),
            //       ],
            //     ),
            //   ),
            // ),

            Expanded(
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

            SizedBox(height: 20.h),

            Row(
              children: [

                if (state.currentStep != 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        ref
                            .read(addExhibitionViewModelProvider.notifier)
                            .previousStep();
                      },
                      child: const Text("Previous"),
                    ),
                  ),

                if (state.currentStep != 0)
                  SizedBox(width: 15.w),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {

                      if (state.currentStep != 4) {

                        ref.read(addExhibitionViewModelProvider.notifier).nextStep();
                        print(ref.read(addExhibitionViewModelProvider).currentStep);
                        print("exhibition data ");

                      } else {

                        final success = await ref
                            .read(addExhibitionViewModelProvider.notifier)
                            .submitExhibition(
                          token: loginState.token!,
                        );

                        if (success && context.mounted) {

                          ScaffoldMessenger.of(context).showSnackBar(
                             SnackBar(
                              content : Text(
                            widget.isEdit
                            ? "Exhibition Updated Successfully"
                                : "Exhibition Added Successfully",
                            ),
                            ),
                          );

                          Navigator.pop(context);
                        }
                      }
                    },
                    child: Text(
                      state.currentStep == 4
                          ? (widget.isEdit ? "Update" : "Submit")
                          : "Next",
                    ),
                  ),
                ),
              ],
            ),

          ],

        ),

      ),

    );

  }


}