// ============================================================
//  profile_viewmodel.dart
//  Path: lib/features/auth/viewmodel/profile_viewmodel.dart
//
//  BUGS FIXED:
//  1. Errors were caught but never surfaced to UI — added print + rethrow awareness
//  2. state.copyWith() for messages was nulling them out incorrectly
//  3. Added console prints at every stage so you can trace the flow
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/widgets/profile_state.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';

import '../data/profile-repository.dart' show ProfileRepository;

// ──────────────────────────────────────────────────────────
//  PROVIDERS
// ──────────────────────────────────────────────────────────

final profileRepositoryProvider =
Provider<ProfileRepository>((_) => ProfileRepository());

final profileViewModelProvider = StateNotifierProvider.family
    .autoDispose<ProfileViewModel, ProfileState, UserModel>(
      (ref, user) => ProfileViewModel(ref.read(profileRepositoryProvider), user),
);

// ──────────────────────────────────────────────────────────
//  VIEW-MODEL
// ──────────────────────────────────────────────────────────
class ProfileViewModel extends StateNotifier<ProfileState> {
  final ProfileRepository _repo;

  ProfileViewModel(this._repo, UserModel initialUser)
      : super(ProfileState(user: initialUser)) {
    print('[ProfileVM] Created for user: ${initialUser.email}');
  }

  // ── UPDATE PROFILE ─────────────────────────────────────
  // Called by: UpdateProfileSheet._submit()
  // Calls:     ProfileRepository.updateProfile()
  // API:       POST /api/app/update-profile
  Future<bool> updateProfile({
    required String name,
    required String email,
    String? phone,
  }) async {
    print('[ProfileVM] updateProfile() started');
    state = state.copyWith(isUpdatingProfile: true);

    try {
      final res = await _repo.updateProfile(
        name:  name,
        email: email,
        phone: phone,
      );

      print('[ProfileVM] updateProfile() response: $res');

      if (res['success'] == true) {
        // ✅ FIX: Parse user safely — if 'user' key missing, keep existing
        final userJson = res['user'];
        final updatedUser = userJson != null
            ? UserModel.fromJson(userJson as Map<String, dynamic>)
            : state.user.copyWith(name: name, email: email, mobile: phone);

        state = state.copyWith(
          isUpdatingProfile: false,
          profileSuccess:    res['message'] ?? 'Profile updated.',
          user:              updatedUser,
        );
        print('[ProfileVM] updateProfile() SUCCESS → ${state.user.name}');
        return true;
      }

      // Server returned success:false
      final errMsg = res['message'] ?? 'Update failed.';
      print('[ProfileVM] updateProfile() FAILED → $errMsg');
      state = state.copyWith(
        isUpdatingProfile: false,
        profileError:      errMsg,
      );
      return false;

    } catch (e) {
      print('[ProfileVM] updateProfile() EXCEPTION → $e');
      state = state.copyWith(
        isUpdatingProfile: false,
        profileError:      e.toString(),
      );
      return false;
    }
  }

  // ── SEND PASSWORD OTP ──────────────────────────────────
  // Called by: ChangePasswordSheet._sendOtp()
  // Calls:     ProfileRepository.sendForgotPasswordOtp()
  // API:       POST /api/app/forgot-password
  Future<bool> sendPasswordOtp({
    required String email,
    required String newPass,
  }) async {
    print('[ProfileVM] sendPasswordOtp() started for $email');
    state = state.copyWith(isSendingOtp: true);

    try {
      final res = await _repo.sendForgotPasswordOtp(
        email:   email,
        newPass: newPass,
      );

      print('[ProfileVM] sendPasswordOtp() response: $res');

      if (res['success'] == true) {
        state = state.copyWith(
          isSendingOtp:    false,
          otpSent:         true,
          passwordSuccess: res['message'] ?? 'OTP sent.',
        );
        print('[ProfileVM] sendPasswordOtp() SUCCESS — OTP sent');
        return true;
      }

      final errMsg = res['message'] ?? 'Failed to send OTP.';
      print('[ProfileVM] sendPasswordOtp() FAILED → $errMsg');
      state = state.copyWith(
        isSendingOtp:  false,
        passwordError: errMsg,
      );
      return false;

    } catch (e) {
      print('[ProfileVM] sendPasswordOtp() EXCEPTION → $e');
      state = state.copyWith(
        isSendingOtp:  false,
        passwordError: e.toString(),
      );
      return false;
    }
  }

  // ── VERIFY OTP ─────────────────────────────────────────
  // Called by: ChangePasswordSheet._verifyOtp()
  // Calls:     ProfileRepository.verifyForgotPasswordOtp()
  // API:       POST /api/app/verify-forgot-password
  Future<bool> verifyPasswordOtp({
    required String email,
    required String otp,
  }) async {
    print('[ProfileVM] verifyPasswordOtp() started → otp=$otp');
    state = state.copyWith(isVerifyingOtp: true);

    try {
      final res = await _repo.verifyForgotPasswordOtp(
        email: email,
        otp:   otp,
      );

      print('[ProfileVM] verifyPasswordOtp() response: $res');

      if (res['success'] == true) {
        state = state.copyWith(
          isVerifyingOtp:  false,
          otpSent:         false,
          passwordSuccess: res['message'] ?? 'Password reset successfully.',
        );
        print('[ProfileVM] verifyPasswordOtp() SUCCESS');
        return true;
      }

      final errMsg = res['message'] ?? 'Invalid OTP.';
      print('[ProfileVM] verifyPasswordOtp() FAILED → $errMsg');
      state = state.copyWith(
        isVerifyingOtp: false,
        passwordError:  errMsg,
      );
      return false;

    } catch (e) {
      print('[ProfileVM] verifyPasswordOtp() EXCEPTION → $e');
      state = state.copyWith(
        isVerifyingOtp: false,
        passwordError:  e.toString(),
      );
      return false;
    }
  }

  void resetOtpState() {
    print('[ProfileVM] resetOtpState()');
    state = state.copyWith(otpSent: false);
  }

  void clearMessages() {
    state = state.copyWith(
      profileError:    null,
      profileSuccess:  null,
      passwordError:   null,
      passwordSuccess: null,
    );
  }
}