import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/forgot_password_repository.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/remember_me_manager.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';

const _otpResendCooldown = 30;

class ForgotPasswordState {
  final bool otpSent;
  final bool isResetComplete;
  final bool isSendingOtp;
  final bool isVerifyingOtp;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final String otp;
  final int resendCooldown;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;
  final String? otpError;
  final String? errorMessage;

  const ForgotPasswordState({
    this.otpSent = false,
    this.isResetComplete = false,
    this.isSendingOtp = false,
    this.isVerifyingOtp = false,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.otp = '',
    this.resendCooldown = 0,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    this.otpError,
    this.errorMessage,
  });

  ForgotPasswordState copyWith({
    bool? otpSent,
    bool? isResetComplete,
    bool? isSendingOtp,
    bool? isVerifyingOtp,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    String? otp,
    int? resendCooldown,
    String? emailError,
    String? passwordError,
    String? confirmPasswordError,
    String? otpError,
    String? errorMessage,
  }) =>
      ForgotPasswordState(
        otpSent: otpSent ?? this.otpSent,
        isResetComplete: isResetComplete ?? this.isResetComplete,
        isSendingOtp: isSendingOtp ?? this.isSendingOtp,
        isVerifyingOtp: isVerifyingOtp ?? this.isVerifyingOtp,
        isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
        isConfirmPasswordVisible:
            isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
        otp: otp ?? this.otp,
        resendCooldown: resendCooldown ?? this.resendCooldown,
        emailError: emailError,
        passwordError: passwordError,
        confirmPasswordError: confirmPasswordError,
        otpError: otpError,
        errorMessage: errorMessage,
      );
}

class ForgotPasswordViewModel extends StateNotifier<ForgotPasswordState> {
  final ForgotPasswordRepository _repository;
  ForgotPasswordViewModel(this._repository) : super(const ForgotPasswordState()) {
    _prefillEmail();
  }

  final emailController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  Timer? _cooldownTimer;

  /// Prefills the email field with the account the user last logged in
  /// with — the "remembered" login email if present, otherwise the last
  /// signed-in user on this device.
  Future<void> _prefillEmail() async {
    final rememberedEmail = await RememberMeManager.getSavedEmail();
    final email = rememberedEmail ?? (await SessionManager.getUser())?.email;

    if (email != null && email.isNotEmpty) {
      emailController.text = email;
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    _cooldownTimer?.cancel();
    super.dispose();
  }

  void togglePasswordVisibility() =>
      state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);

  void toggleConfirmPasswordVisibility() => state =
      state.copyWith(isConfirmPasswordVisible: !state.isConfirmPasswordVisible);

  void onOtpChanged(String value) =>
      state = state.copyWith(otp: value, otpError: null);

  bool _validateDetails() {
    String? emailError, passwordError, confirmPasswordError;

    if (emailController.text.trim().isEmpty) {
      emailError = "Email is required";
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(emailController.text.trim())) {
      emailError = "Enter a valid email";
    }

    if (newPasswordController.text.isEmpty) {
      passwordError = "New password is required";
    } else if (newPasswordController.text.length < 6) {
      passwordError = "Minimum 6 characters required";
    }

    if (confirmPasswordController.text.isEmpty) {
      confirmPasswordError = "Please confirm your password";
    } else if (confirmPasswordController.text != newPasswordController.text) {
      confirmPasswordError = "Passwords do not match";
    }

    state = state.copyWith(
      emailError: emailError,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    );

    return emailError == null &&
        passwordError == null &&
        confirmPasswordError == null;
  }

  Future<bool> sendOtp() async {
    if (!_validateDetails()) return false;

    try {
      state = state.copyWith(isSendingOtp: true, errorMessage: null);

      final response = await _repository.sendOtp(
        email: emailController.text.trim(),
        newPass: newPasswordController.text,
      );

      if (response['success'] == true) {
        state = state.copyWith(isSendingOtp: false, otpSent: true, otp: '');
        _startCooldown();
        return true;
      }

      state = state.copyWith(
        isSendingOtp: false,
        errorMessage: response['message'] ?? 'Could not send code. Please try again.',
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isSendingOtp: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> resendOtp() async {
    if (state.resendCooldown > 0) return false;
    return sendOtp();
  }

  Future<bool> verifyOtp() async {
    if (state.otp.length < 6) {
      state = state.copyWith(otpError: "Enter the full 6-digit code");
      return false;
    }

    try {
      state = state.copyWith(isVerifyingOtp: true, errorMessage: null, otpError: null);

      final response = await _repository.verifyOtp(
        email: emailController.text.trim(),
        otp: state.otp,
      );

      if (response['success'] == true) {
        _cooldownTimer?.cancel();
        state = state.copyWith(isVerifyingOtp: false, isResetComplete: true);
        return true;
      }

      state = state.copyWith(
        isVerifyingOtp: false,
        errorMessage: response['message'] ?? 'Invalid or expired code.',
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isVerifyingOtp: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  void _startCooldown() {
    _cooldownTimer?.cancel();
    state = state.copyWith(resendCooldown: _otpResendCooldown);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.resendCooldown <= 1) {
        timer.cancel();
        state = state.copyWith(resendCooldown: 0);
      } else {
        state = state.copyWith(resendCooldown: state.resendCooldown - 1);
      }
    });
  }
}

final forgotPasswordRepositoryProvider =
    Provider((ref) => ForgotPasswordRepository());

final forgotPasswordViewModelProvider = StateNotifierProvider.autoDispose<
    ForgotPasswordViewModel, ForgotPasswordState>(
  (ref) => ForgotPasswordViewModel(ref.read(forgotPasswordRepositoryProvider)),
);
