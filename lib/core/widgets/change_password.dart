// ============================================================
//  change_password.dart
//  Path: lib/core/widgets/change_password.dart
//
//  BUGS FIXED:
//  1. API errors were silently swallowed — now shown as snackbar
//  2. Added print traces so you can follow the flow in console
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/profile_widgets.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/profile_viewmodel.dart';

class ChangePasswordSheet extends StatefulWidget {
  final String email;
  final ProfileViewModel viewModel;

  const ChangePasswordSheet({
    super.key,
    required this.email,
    required this.viewModel,
  });

  @override
  State<ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends State<ChangePasswordSheet> {
  final _newPassCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _otpCtrl     = TextEditingController();

  bool _newPassVisible = false;
  bool _confirmVisible = false;
  bool _otpSent        = false;
  bool _isLoading      = false;

  String? _passError;
  String? _confirmError;
  String? _otpError;

  @override
  void dispose() {
    _newPassCtrl.dispose();
    _confirmCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  bool _validatePassword() {
    setState(() {
      _passError = _newPassCtrl.text.length < 6
          ? 'Minimum 6 characters required'
          : null;
      _confirmError = _confirmCtrl.text != _newPassCtrl.text
          ? 'Passwords do not match'
          : null;
    });
    return _passError == null && _confirmError == null;
  }

  bool _validateOtp() {
    setState(() {
      _otpError = _otpCtrl.text.trim().isEmpty ? 'Please enter the OTP' : null;
    });
    return _otpError == null;
  }

  // ── STEP 1: Send OTP ────────────────────────────────────
  // Calls: ProfileViewModel.sendPasswordOtp()
  // → ProfileRepository.sendForgotPasswordOtp()
  // → POST /api/app/forgot-password
  Future<void> _sendOtp() async {
    if (!_validatePassword()) return;

    print('[ChangePasswordSheet] _sendOtp() called for ${widget.email}');
    setState(() => _isLoading = true);

    final ok = await widget.viewModel.sendPasswordOtp(
      email:   widget.email,
      newPass: _newPassCtrl.text.trim(),
    );

    print('[ChangePasswordSheet] _sendOtp() result → ok=$ok');
    setState(() => _isLoading = false);

    if (ok) {
      setState(() => _otpSent = true);
    } else {
      // ✅ FIX: Show the actual error message from the API
      if (!mounted) return;
      final errMsg = widget.viewModel.state.passwordError ?? 'Failed to send OTP.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errMsg),
          backgroundColor: const Color(0xFFD94F4F),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        ),
      );
    }
  }

  // ── STEP 2: Verify OTP ──────────────────────────────────
  // Calls: ProfileViewModel.verifyPasswordOtp()
  // → ProfileRepository.verifyForgotPasswordOtp()
  // → POST /api/app/verify-forgot-password
  Future<void> _verifyOtp() async {
    if (!_validateOtp()) return;

    print('[ChangePasswordSheet] _verifyOtp() called → otp=${_otpCtrl.text.trim()}');
    setState(() => _isLoading = true);

    final ok = await widget.viewModel.verifyPasswordOtp(
      email: widget.email,
      otp:   _otpCtrl.text.trim(),
    );

    print('[ChangePasswordSheet] _verifyOtp() result → ok=$ok');
    setState(() => _isLoading = false);

    if (!mounted) return;

    if (ok) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Password reset successfully ✓'),
          backgroundColor: context.appTheme.primaryLight,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        ),
      );
    } else {
      // ✅ FIX: Show the actual error from the server
      final errMsg = widget.viewModel.state.passwordError ?? 'Invalid OTP. Try again.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errMsg),
          backgroundColor: const Color(0xFFD94F4F),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return ProfileSheetBase(
      title:    'Change Password',
      subtitle: 'Reset your account password',
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _otpSent ? _otpStep(theme) : _passwordStep(theme),
      ),
    );
  }

  Widget _passwordStep(AppTheme theme) => Column(
    key: const ValueKey('step_password'),
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: theme.surfaceAlt,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: theme.border),
        ),
        child: Row(
          children: [
            Icon(Icons.info_outline_rounded,
                color: theme.primaryLight, size: 16.sp),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                'OTP will be sent to ${widget.email}',
                style: TextStyle(fontSize: 12.sp, color: theme.textSecondary),
              ),
            ),
          ],
        ),
      ),

      SizedBox(height: 20.h),

      SheetTextField(
        controller:        _newPassCtrl,
        label:             'New Password',
        hint:              'Enter new password',
        icon:              Icons.lock_outline_rounded,
        isPassword:        true,
        isPasswordVisible: _newPassVisible,
        onTogglePassword:  () => setState(() => _newPassVisible = !_newPassVisible),
        errorText:         _passError,
      ),

      SizedBox(height: 16.h),

      SheetTextField(
        controller:        _confirmCtrl,
        label:             'Confirm Password',
        hint:              'Re-enter new password',
        icon:              Icons.lock_outline_rounded,
        isPassword:        true,
        isPasswordVisible: _confirmVisible,
        onTogglePassword:  () => setState(() => _confirmVisible = !_confirmVisible),
        errorText:         _confirmError,
      ),

      SizedBox(height: 28.h),

      ProfileGoldButton(
        text:      'Send OTP',
        isLoading: _isLoading,
        onPressed: _sendOtp,
      ),
    ],
  );

  Widget _otpStep(AppTheme theme) => Column(
    key: const ValueKey('step_otp'),
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            theme.accentGold.withOpacity(0.12),
            theme.accentGoldLight.withOpacity(0.08),
          ]),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: theme.accentGold.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(Icons.mark_email_read_outlined,
                color: theme.accentGold, size: 20.sp),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('OTP Sent!',
                      style: TextStyle(
                          fontSize: 13.sp,
                          color: theme.textMain,
                          fontWeight: FontWeight.w700)),
                  SizedBox(height: 2.h),
                  Text(
                    'Check ${widget.email} for your 6-digit code.',
                    style: TextStyle(fontSize: 12.sp, color: theme.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      SizedBox(height: 24.h),

      SheetTextField(
        controller:   _otpCtrl,
        label:        'Enter OTP',
        hint:         '6-digit code',
        icon:         Icons.pin_outlined,
        keyboardType: TextInputType.number,
        errorText:    _otpError,
      ),

      SizedBox(height: 12.h),

      Align(
        alignment: Alignment.centerRight,
        child: GestureDetector(
          onTap: () => setState(() {
            _otpSent = false;
            _otpCtrl.clear();
          }),
          child: Text(
            'Resend / Change password',
            style: TextStyle(
                fontSize: 12.sp,
                color: theme.primaryLight,
                fontWeight: FontWeight.w600),
          ),
        ),
      ),

      SizedBox(height: 28.h),

      ProfileGoldButton(
        text:      'Verify & Reset Password',
        isLoading: _isLoading,
        onPressed: _verifyOtp,
      ),
    ],
  );
}