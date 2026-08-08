// ============================================================
//  update_profile_viewmodel.dart
//  Path: lib/features/auth/viewmodel/update_profile_viewmodel.dart
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/profile_qr/update_qr_repository.dart';

// ── STATE ─────────────────────────────────────────────────
class UpdateProfileState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const UpdateProfileState({
    this.isLoading      = false,
    this.error,
    this.successMessage,
  });

  UpdateProfileState copyWith({
    bool?   isLoading,
    String? error,
    String? successMessage,
  }) =>
      UpdateProfileState(
        isLoading:      isLoading      ?? this.isLoading,
        error:          error,
        successMessage: successMessage,
      );
}

// ── PROVIDERS ─────────────────────────────────────────────
final updateProfileRepositoryProvider =
Provider<UpdateProfileRepository>((_) => UpdateProfileRepository());

final updateProfileViewModelProvider = StateNotifierProvider
    .autoDispose<UpdateProfileViewModel, UpdateProfileState>(
      (ref) => UpdateProfileViewModel(
    ref.read(updateProfileRepositoryProvider),
    ref,
  ),
);

// ── VIEW-MODEL ────────────────────────────────────────────
class UpdateProfileViewModel extends StateNotifier<UpdateProfileState> {
  final UpdateProfileRepository _repo;
  final Ref _ref;

  UpdateProfileViewModel(this._repo, this._ref)
      : super(const UpdateProfileState());

  Future<bool> updateProfile({
    required String name,
    required String mobileNumber,
    required String country,
    required String stateName,
    required String city,
    required String designation,
    required String companyName,
    required String address,
    required String pincode,
    required String website,
    required String yourIndustry,
    required String productsLookingFor,
    required String howDoKnowAboutUs,
  }) async {
    final loginState = _ref.read(loginViewModelProvider);
    final userId = loginState.user?.id;
    final token = loginState.token ?? '';
    final qrCode = loginState.user?.qrCode ?? '';

    if (userId == null) {
      state = state.copyWith(error: 'User not logged in');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final updatedUser = await _repo.updateProfile(
        userId: userId,
        existingToken: token,
        existingQrCode: qrCode,
        name: name,
        mobileNumber: mobileNumber,
        country: country,
        stateName: stateName, // ✅ FIXED
        city: city,
        designation: designation,
        companyName: companyName,
        address: address,
        pincode: pincode,
        website: website,
        yourIndustry: yourIndustry,
        productsLookingFor: productsLookingFor,
        howDoKnowAboutUs: howDoKnowAboutUs,
      );

      _ref.read(loginViewModelProvider.notifier).updateUser(updatedUser);

      state = state.copyWith(
        isLoading: false,
        successMessage: 'Profile updated',
      );

      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
}