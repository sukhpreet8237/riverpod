// ============================================================
//  profile_state.dart
//  Path: lib/features/auth/viewmodel/profile_state.dart
//
//  BUG FIXED:
//  The original copyWith() always nulled out message strings
//  even when the caller didn't pass them. This meant errors/success
//  messages were immediately wiped. Fixed with a sentinel pattern.
// ============================================================

import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';

// Sentinel object used to detect "not provided" vs "intentionally null"
const _keep = Object();

class ProfileState {
  final UserModel user;

  // ── Loading flags ──────────────────────────────────────
  final bool isUpdatingProfile;
  final bool isSendingOtp;
  final bool isVerifyingOtp;
  final bool otpSent;

  // ── Feedback messages ──────────────────────────────────
  final String? profileError;
  final String? profileSuccess;
  final String? passwordError;
  final String? passwordSuccess;

  const ProfileState({
    required this.user,
    this.isUpdatingProfile = false,
    this.isSendingOtp      = false,
    this.isVerifyingOtp    = false,
    this.otpSent           = false,
    this.profileError,
    this.profileSuccess,
    this.passwordError,
    this.passwordSuccess,
  });

  // ✅ FIX: Use sentinel so callers can choose to:
  //   - Preserve existing message: don't pass the param
  //   - Explicitly clear it:       pass null
  //   - Set a new value:           pass a string
  ProfileState copyWith({
    UserModel? user,
    bool?      isUpdatingProfile,
    bool?      isSendingOtp,
    bool?      isVerifyingOtp,
    bool?      otpSent,
    Object?    profileError    = _keep,
    Object?    profileSuccess  = _keep,
    Object?    passwordError   = _keep,
    Object?    passwordSuccess = _keep,
  }) =>
      ProfileState(
        user:              user              ?? this.user,
        isUpdatingProfile: isUpdatingProfile ?? this.isUpdatingProfile,
        isSendingOtp:      isSendingOtp      ?? this.isSendingOtp,
        isVerifyingOtp:    isVerifyingOtp    ?? this.isVerifyingOtp,
        otpSent:           otpSent           ?? this.otpSent,

        // If sentinel → keep existing value. Otherwise use what was passed.
        profileError:    identical(profileError,    _keep) ? this.profileError    : profileError    as String?,
        profileSuccess:  identical(profileSuccess,  _keep) ? this.profileSuccess  : profileSuccess  as String?,
        passwordError:   identical(passwordError,   _keep) ? this.passwordError   : passwordError   as String?,
        passwordSuccess: identical(passwordSuccess, _keep) ? this.passwordSuccess : passwordSuccess as String?,
      );
}