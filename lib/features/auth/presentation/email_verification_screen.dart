import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthScaffold.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/primary_button.dart';
import '../viewmodel/email_verification_viewModel.dart';
import '../viewmodel/login_viewmodel.dart';

class EmailVerificationScreen extends ConsumerWidget {
  final String email;
  final String userId;

  const EmailVerificationScreen({
    super.key,
    required this.email,
    required this.userId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(emailVerificationProvider);
    final viewModel =
    ref.read(emailVerificationProvider.notifier);
    final theme = context.appTheme;

    final defaultPinTheme = PinTheme(
      width: 52.w,
      height: 60.h,
      textStyle: TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.w700,
        color: theme.primary,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: theme.border,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
    );

    final focusedPinTheme =
    defaultPinTheme.copyDecorationWith(
      border: Border.all(
        color: theme.accentGold,
        width: 2,
      ),
    );

    return AuthScaffold(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 16.h,
        ),
        child: Column(
          children: [

            /// Back Button
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () => context.pop(),
                child: Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.border,
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 18.sp,
                    color: theme.primary,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20.h),

            /// Logo Animation
            TweenAnimationBuilder<double>(
              duration:
              const Duration(milliseconds: 700),
              tween: Tween(
                begin: .8,
                end: 1,
              ),
              builder: (_, value, child) {
                return Transform.scale(
                  scale: value,
                  child: child,
                );
              },
              child: Container(
                width: 100.w,
                height: 100.w,
                padding: EdgeInsets.all(18.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: theme.primary
                          .withOpacity(.12),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Image.asset(
                  "assets/images/applogo.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            SizedBox(height: 40.h),

            /// Title
            Text(
              "Verify Your Email",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w800,
                color: theme.primaryAccent,
              ),
            ),

            SizedBox(height: 12.h),

            Text(
              "We've sent a verification code to",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.textSecondary,
              ),
            ),

            SizedBox(height: 14.h),

            /// Email Card
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(
                color: theme.primary
                    .withOpacity(.08),
                borderRadius:
                BorderRadius.circular(14.r),
              ),
              child: Text(
                email,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.primaryAccent,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
            ),

            SizedBox(height: 40.h),

            /// OTP Input
            Pinput(
              length: 6,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: focusedPinTheme,
              onChanged: viewModel.onOtpChanged,
              onCompleted: viewModel.onOtpChanged,
            ),

            SizedBox(height: 24.h),

            /// Resend Button
            TextButton.icon(
              onPressed: () {
                AppToast.info(context, "OTP resend coming soon");
              },
              icon: Icon(
                Icons.refresh_rounded,
                color: theme.accent,
                size: 18.sp,
              ),
              label: Text(
                "Resend Code",
                style: TextStyle(
                  color: theme.accent,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
            ),

            SizedBox(height: 50.h),

            /// Verify Button
            PrimaryButton(
              title: "Verify Email",
              isLoading: state.isLoading,
              onTap: (state.isLoading || state.otp.length < 6)
                  ? null
                  : () async {
                final success =
                await viewModel.verifyOtp(
                  otp: state.otp,
                  userId: userId,
                  email: email,
                );

                if (success &&
                    context.mounted) {
                  final verifiedUser =
                      ref.read(emailVerificationProvider).user;
                  if (verifiedUser != null) {
                    ref
                        .read(loginViewModelProvider.notifier)
                        .setSession(verifiedUser);
                  }
                  AppToast.success(context, "Email verified successfully!");
                  context.push(
                    '/congratulations',
                  );
                } else {
                  if (context.mounted) {
                    final freshError =
                        ref.read(emailVerificationProvider).errorMessage;
                    AppToast.error(
                      context,
                      freshError ?? "OTP verification failed",
                    );

                    viewModel.clearError();
                  }
                }
              },
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:pinput/pinput.dart';
// import 'package:riverpod_sm_practise/core/widgets/AuthScaffold.dart';
// import '../../../core/widgets/primary_button.dart';
// import '../../../core/theme/app_colors.dart';
// import '../../../core/theme/app_text_styles.dart';
// import '../viewmodel/email_verification_viewModel.dart';
//
// class EmailVerificationScreen extends ConsumerWidget {
//   final String email;
//   final String userId;
//
//   const EmailVerificationScreen({
//     super.key,
//     required this.email,
//     required this.userId,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(emailVerificationProvider);
//     final viewModel = ref.read(emailVerificationProvider.notifier);
//
//     final defaultPinTheme = PinTheme(
//       width: 50.w,
//       height: 60.h,
//       textStyle: TextStyle(
//         fontSize: 20.sp,
//         fontWeight: FontWeight.w600,
//         color: AppColors.dark,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: AppColors.secondary.withOpacity(0.4),
//         ),
//       ),
//     );
//
//     final focusedPinTheme = defaultPinTheme.copyDecorationWith(
//       border: Border.all(color: AppColors.primary, width: 2),
//     );
//
//     return AuthScaffold(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             /// Back + Progress
//             Row(
//               children: [
//                 GestureDetector(
//                   onTap: () => context.pop(),
//                   child: Icon(
//                     Icons.arrow_back_ios_new_rounded,
//                     color: AppColors.primary,
//                   ),
//                 ),
//                 SizedBox(width: 16.w),
//                 Expanded(
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(4),
//                     child: LinearProgressIndicator(
//                       value: 0.75,
//                       minHeight: 4.h,
//                       backgroundColor: AppColors.secondary.withOpacity(0.2),
//                       valueColor:
//                       AlwaysStoppedAnimation(AppColors.primary),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 50.h),
//
//             /// Title
//             Text(
//               "Verify Your Email",
//               style: TextStyle(
//                 fontSize: 30.sp,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.dark,
//               ),
//             ),
//
//             SizedBox(height: 10.h),
//
//             /// Subtitle
//             Text(
//               "We’ve sent a 6-digit verification code to",
//               style: TextStyle(
//                 fontSize: 15.sp,
//                 color: AppColors.textLight,
//               ),
//             ),
//
//             SizedBox(height: 4.h),
//
//             Text(
//               email,
//               style: TextStyle(
//                 fontSize: 15.sp,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.primary,
//               ),
//             ),
//
//             SizedBox(height: 40.h),
//
//             /// OTP
//             Center(
//               child: Pinput(
//                 length: 6,
//                 defaultPinTheme: defaultPinTheme,
//                 focusedPinTheme: focusedPinTheme,
//                 onChanged: viewModel.onOtpChanged,
//                 onCompleted: viewModel.onOtpChanged,
//               ),
//             ),
//
//             SizedBox(height: 24.h),
//
//             /// Resend
//             Center(
//               child: GestureDetector(
//                 onTap: () {
//                   // call resend method if you have one
//                 },
//                 child: Text(
//                   "Didn’t receive the code? Resend",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: AppColors.secondary,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//
//             const Spacer(),
//
//             /// Verify Button
//             PrimaryButton(
//               text: state.isLoading
//                   ? "Verifying..."
//                   : "Verify Email",
//               isLoading: state.isLoading,
//               onPressed: state.isLoading
//                   ? null
//                   : () async {
//                 final success = await viewModel.verifyOtp(
//                   otp: state.otp,
//                   userId: userId,
//                 );
//
//                 if (success && context.mounted) {
//                   context.push('/congratulations');
//                 } else {
//                   if (state.errorMessage != null &&
//                       context.mounted) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(state.errorMessage!),
//                         backgroundColor: AppColors.primary,
//                       ),
//                     );
//                     viewModel.clearError();
//                   }
//                 }
//               },
//             ),
//
//             SizedBox(height: 20.h),
//           ],
//         ),
//       ),
//     );
//   }
// }