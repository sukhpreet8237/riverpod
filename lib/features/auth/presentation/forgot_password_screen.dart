import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthFormContainer.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthScaffold.dart';
import 'package:riverpod_sm_practise/core/widgets/app_text_field.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/forgot_password_viewmodel.dart';

const _errorColor = Color(0xFFD94F4F);

class ForgotPasswordScreen extends ConsumerWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;
    final state = ref.watch(forgotPasswordViewModelProvider);
    final viewModel = ref.read(forgotPasswordViewModelProvider.notifier);

    return AuthScaffold(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Back button
            GestureDetector(
              onTap: () => context.pop(),
              child: Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: theme.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: theme.border),
                ),
                child: Icon(Icons.arrow_back_ios_new_rounded,
                    size: 18.sp, color: theme.primaryAccent),
              ),
            ),

            SizedBox(height: 28.h),

            /// Animated icon badge — reflects current step
            TweenAnimationBuilder<double>(
              key: ValueKey(state.isResetComplete
                  ? 'done'
                  : state.otpSent
                      ? 'otp'
                      : 'details'),
              duration: const Duration(milliseconds: 400),
              tween: Tween(begin: 0.7, end: 1),
              curve: Curves.easeOutBack,
              builder: (_, value, child) =>
                  Transform.scale(scale: value, child: child),
              child: Container(
                width: 68.w,
                height: 68.w,
                decoration: BoxDecoration(
                  gradient: theme.navyGradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: theme.primary.withOpacity(.25),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  state.isResetComplete
                      ? Icons.verified_rounded
                      : state.otpSent
                          ? Icons.mark_email_read_rounded
                          : Icons.lock_reset_rounded,
                  color: theme.accentGold,
                  size: 30.sp,
                ),
              ),
            ),

            SizedBox(height: 20.h),

            Text(
              state.isResetComplete
                  ? "All Set!"
                  : state.otpSent
                      ? "Check Your Inbox"
                      : "Forgot Password?",
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w800,
                color: theme.textMain,
                letterSpacing: -0.5,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              state.isResetComplete
                  ? "Your password has been reset successfully."
                  : state.otpSent
                      ? "Enter the 6-digit code sent to ${viewModel.emailController.text.trim()}"
                      : "No worries — enter your email and a new password, and we'll send you a verification code.",
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.textMain.withOpacity(0.6),
                height: 1.5,
              ),
            ),

            if (!state.isResetComplete) ...[
              SizedBox(height: 18.h),
              _StepDots(activeIndex: state.otpSent ? 1 : 0),
            ],

            SizedBox(height: 28.h),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.06, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: state.isResetComplete
                  ? const _SuccessStep(key: ValueKey('success'))
                  : state.otpSent
                      ? _OtpStep(
                          key: const ValueKey('otp'),
                          state: state,
                          viewModel: viewModel,
                        )
                      : _DetailsStep(
                          key: const ValueKey('details'),
                          state: state,
                          viewModel: viewModel,
                        ),
            ),

            SizedBox(height: 28.h),
          ],
        ),
      ),
    );
  }
}

/// ── Step progress indicator ──────────────────────────────────
class _StepDots extends StatelessWidget {
  final int activeIndex;
  const _StepDots({required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Row(
      children: List.generate(2, (i) {
        final active = i <= activeIndex;
        return Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: i == activeIndex ? 26.w : 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              gradient: active ? theme.goldGradient : null,
              color: active ? null : theme.border,
            ),
          ),
        );
      }),
    );
  }
}

/// ── Step 1: email + new password ─────────────────────────────
class _DetailsStep extends ConsumerWidget {
  final ForgotPasswordState state;
  final ForgotPasswordViewModel viewModel;

  const _DetailsStep({
    super.key,
    required this.state,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthFormContainer(
      child: Column(
        children: [
          AppTextField(
            controller: viewModel.emailController,
            label: "Email",
            hint: "name@example.com",
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            errorText: state.emailError,
          ),
          SizedBox(height: 18.h),
          AppTextField(
            controller: viewModel.newPasswordController,
            label: "New Password",
            hint: "Enter a new password",
            icon: Icons.lock_outline,
            isPassword: true,
            isPasswordVisible: state.isPasswordVisible,
            onTogglePassword: viewModel.togglePasswordVisibility,
            errorText: state.passwordError,
          ),
          SizedBox(height: 18.h),
          AppTextField(
            controller: viewModel.confirmPasswordController,
            label: "Confirm Password",
            hint: "Re-enter the new password",
            icon: Icons.lock_person_outlined,
            isPassword: true,
            isPasswordVisible: state.isConfirmPasswordVisible,
            onTogglePassword: viewModel.toggleConfirmPasswordVisibility,
            errorText: state.confirmPasswordError,
          ),
          SizedBox(height: 28.h),
          PrimaryButton(
            title: "Send Verification Code",
            isLoading: state.isSendingOtp,
            onTap: state.isSendingOtp
                ? null
                : () async {
                    FocusScope.of(context).unfocus();
                    final success = await viewModel.sendOtp();
                    if (!context.mounted) return;

                    final latest = ref.read(forgotPasswordViewModelProvider);
                    if (success) {
                      AppToast.success(context, "Verification code sent to your email");
                    } else if (latest.errorMessage != null) {
                      AppToast.error(context, latest.errorMessage!);
                    }
                  },
          ),
        ],
      ),
    );
  }
}

/// ── Step 2: OTP entry ────────────────────────────────────────
class _OtpStep extends ConsumerWidget {
  final ForgotPasswordState state;
  final ForgotPasswordViewModel viewModel;

  const _OtpStep({
    super.key,
    required this.state,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;

    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 56.h,
      textStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        color: theme.primaryAccent,
      ),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: theme.accentGold, width: 2),
    );

    final errorPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: _errorColor, width: 1.5),
    );

    return AuthFormContainer(
      child: Column(
        children: [
          Pinput(
            length: 6,
            defaultPinTheme: defaultPinTheme,
            focusedPinTheme: focusedPinTheme,
            errorPinTheme: errorPinTheme,
            forceErrorState: state.otpError != null,
            onChanged: viewModel.onOtpChanged,
            onCompleted: viewModel.onOtpChanged,
          ),
          if (state.otpError != null) ...[
            SizedBox(height: 10.h),
            Text(
              state.otpError!,
              style: TextStyle(color: _errorColor, fontSize: 12.sp),
            ),
          ],
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Didn't get the code? ",
                style: TextStyle(color: theme.textSecondary, fontSize: 13.sp),
              ),
              GestureDetector(
                onTap: state.resendCooldown > 0
                    ? null
                    : () async {
                        final success = await viewModel.resendOtp();
                        if (!context.mounted) return;

                        final latest = ref.read(forgotPasswordViewModelProvider);
                        if (success) {
                          AppToast.info(context, "A new code has been sent");
                        } else if (latest.errorMessage != null) {
                          AppToast.error(context, latest.errorMessage!);
                        }
                      },
                child: Text(
                  state.resendCooldown > 0
                      ? "Resend in ${state.resendCooldown}s"
                      : "Resend",
                  style: TextStyle(
                    color: state.resendCooldown > 0
                        ? theme.textMuted
                        : theme.accentGold,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 28.h),
          PrimaryButton(
            title: "Verify & Reset Password",
            isLoading: state.isVerifyingOtp,
            onTap: state.isVerifyingOtp
                ? null
                : () async {
                    FocusScope.of(context).unfocus();
                    final success = await viewModel.verifyOtp();
                    if (!context.mounted) return;

                    final latest = ref.read(forgotPasswordViewModelProvider);
                    if (!success && latest.errorMessage != null) {
                      AppToast.error(context, latest.errorMessage!);
                    }
                  },
          ),
        ],
      ),
    );
  }
}

/// ── Step 3: success ──────────────────────────────────────────
class _SuccessStep extends StatelessWidget {
  const _SuccessStep({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return AuthFormContainer(
      child: Column(
        children: [
          Icon(Icons.check_circle_rounded, color: theme.sage, size: 56.sp),
          SizedBox(height: 16.h),
          Text(
            "You can now sign in using your new password.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              color: theme.textMain.withOpacity(0.7),
              height: 1.5,
            ),
          ),
          SizedBox(height: 28.h),
          PrimaryButton(
            title: "Back to Login",
            onTap: () => context.go('/login'),
          ),
        ],
      ),
    );
  }
}
