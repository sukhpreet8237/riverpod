// ============================================================
//  login_viewmodel.dart  (FIXED)
//  Path: lib/features/auth/viewmodel/login_viewmodel.dart
//
//  BUG FIXED: response['user']['id'] — NOT ['_id']
//  Your API returns "id" at the user level, not "_id"
// ============================================================
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/core/network/api_client.dart';
// import 'package:riverpod_sm_practise/features/auth/data/login_repository.dart';
// import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
//
// class LoginState {
//   final bool isLoading;
//   final bool isPasswordVisible;
//   final bool isLoggingOut;
//   final String? errorMessage;
//   final String? emailError;
//   final String? passwordError;
//   final UserModel? user;
//   final String? token;
//
//   const LoginState({
//     this.isLoading         = false,
//     this.isPasswordVisible = false,
//     this.isLoggingOut      = false,
//     this.errorMessage,
//     this.emailError,
//     this.passwordError,
//     this.user,
//     this.token,
//   });
//
//   LoginState copyWith({
//     bool?      isLoading,
//     bool?      isPasswordVisible,
//     bool?      isLoggingOut,
//     String?    errorMessage,
//     String?    emailError,
//     String?    passwordError,
//     UserModel? user,
//     String?    token,
//   }) =>
//       LoginState(
//         isLoading:         isLoading         ?? this.isLoading,
//         isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
//         isLoggingOut:      isLoggingOut      ?? this.isLoggingOut,
//         errorMessage:      errorMessage,
//         emailError:        emailError,
//         passwordError:     passwordError,
//         user:              user              ?? this.user,
//         token:             token             ?? this.token,
//       );
//
//   bool get isLoggedIn => user != null && token != null;
// }
//
// class LoginViewModel extends StateNotifier<LoginState> {
//   final LoginRepository repository;
//   LoginViewModel(this.repository) : super(const LoginState());
//
//   final emailController    = TextEditingController();
//   final passwordController = TextEditingController();
//
//   @override
//   void dispose() {
//     emailController.dispose();
//     passwordController.dispose();
//     super.dispose();
//   }
//
//   void togglePasswordVisibility() =>
//       state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
//
//   void clearError() => state = state.copyWith(errorMessage: null);
//
//   bool validateFields() {
//     String? emailError, passwordError;
//     if (emailController.text.isEmpty) {
//       emailError = 'Email is required';
//     } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
//         .hasMatch(emailController.text)) {
//       emailError = 'Invalid email format';
//     }
//     if (passwordController.text.isEmpty) passwordError = 'Password is required';
//     if (emailError != null || passwordError != null) {
//       state = state.copyWith(emailError: emailError, passwordError: passwordError);
//       return false;
//     }
//     state = state.copyWith(emailError: null, passwordError: null);
//     return true;
//   }
//
//   Future<bool> loginUser() async {
//     try {
//       state = state.copyWith(isLoading: true, errorMessage: null);
//
//       final response = await repository.login(
//         email:    emailController.text.trim(),
//         password: passwordController.text.trim(),
//       );
//
//       print('[LoginVM] Full login response: $response');
//
//       final token    = response['token'] as String?;
//       final userJson = response['user']  as Map<String, dynamic>?;
//
//       print('[LoginVM] token  → $token');
//       print('[LoginVM] userId → ${userJson?['id']}');
//       print('[LoginVM] name   → ${userJson?['name']}');
//
//       final user = UserModel(
//         id:     userJson?['id'],                         // ✅ 'id' not '_id'
//         name:   userJson?['name']                ?? emailController.text.trim(),
//         email:  userJson?['email']               ?? emailController.text.trim(),
//         mobile: userJson?['mobile_number']?.toString(),
//         token:  token,
//       );
//
//       state = state.copyWith(isLoading: false, user: user, token: token);
//       print('[LoginVM] SUCCESS — userId: ${user.id}  token: $token');
//       return true;
//
//     } catch (e) {
//       print('[LoginVM] ERROR: $e');
//       state = state.copyWith(isLoading: false, errorMessage: e.toString());
//       return false;
//     }
//   }
//
//   Future<bool> logout() async {
//     final token = state.token;
//     if (token == null) { _clearSession(); return true; }
//     state = state.copyWith(isLoggingOut: true);
//     try {
//       await repository.logout(token: token);
//       _clearSession();
//       return true;
//     } catch (e) {
//       print('[LoginVM] logout ERROR: $e');
//       _clearSession();
//       return true;
//     }
//   }
//
//   void _clearSession() {
//     state = const LoginState();
//     emailController.clear();
//     passwordController.clear();
//     print('[LoginVM] Session cleared');
//   }
// }
//
// final loginRepositoryProvider =
// Provider((ref) => LoginRepository(ref.read(apiClientProvider)));
//
// final loginViewModelProvider =
// StateNotifierProvider<LoginViewModel, LoginState>(
//       (ref) => LoginViewModel(ref.read(loginRepositoryProvider)),
// );




// ============================================================
//  login_viewmodel.dart  (UPDATED — parses full user from login)
//  Path: lib/features/auth/viewmodel/login_viewmodel.dart
// ============================================================

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/features/auth/data/login_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/remember_me_manager.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_viewmodel.dart';

class LoginState {
  final bool isLoading;
  final bool isPasswordVisible;
  final bool isLoggingOut;
  final bool isDeletingAccount;
  final bool rememberMe;
  final String? errorMessage;
  final String? emailError;
  final String? passwordError;
  final UserModel? user;
  final String? token;

  const LoginState({
    this.isLoading         = false,
    this.isPasswordVisible = false,
    this.isLoggingOut      = false,
    this.isDeletingAccount = false,
    this.rememberMe        = false,
    this.errorMessage,
    this.emailError,
    this.passwordError,
    this.user,
    this.token,
  });

  LoginState copyWith({
    bool?      isLoading,
    bool?      isPasswordVisible,
    bool?      isLoggingOut,
    bool?      isDeletingAccount,
    bool?      rememberMe,
    String?    errorMessage,
    String?    emailError,
    String?    passwordError,
    UserModel? user,
    String?    token,
  }) =>
      LoginState(
        isLoading:         isLoading         ?? this.isLoading,
        isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
        isLoggingOut:      isLoggingOut      ?? this.isLoggingOut,
        isDeletingAccount: isDeletingAccount ?? this.isDeletingAccount,
        rememberMe:        rememberMe        ?? this.rememberMe,
        errorMessage:      errorMessage,
        emailError:        emailError,
        passwordError:     passwordError,
        user:              user              ?? this.user,
        token:             token             ?? this.token,
      );

  bool get isLoggedIn => user != null && token != null;
}

class LoginViewModel extends StateNotifier<LoginState> {
  final LoginRepository repository;
  final Ref _ref;
  LoginViewModel(this.repository, this._ref) : super(const LoginState()) {
    _loadRememberedCredentials();
  }

  final emailController    = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void togglePasswordVisibility() =>
      state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);

  void toggleRememberMe() =>
      state = state.copyWith(rememberMe: !state.rememberMe);

  void clearError() => state = state.copyWith(errorMessage: null);

  /// Populates in-memory session state from a [UserModel] that was already
  /// persisted elsewhere (e.g. right after signup's OTP verification),
  /// so routes reading this provider don't see a "logged out" state until
  /// the app is restarted.
  void setSession(UserModel user) {
    state = state.copyWith(user: user, token: user.token);
  }

  /// Prefills the form with previously "remembered" credentials, if any.
  Future<void> _loadRememberedCredentials() async {
    final saved = await RememberMeManager.getSaved();
    if (saved == null) return;

    emailController.text = saved.email;
    passwordController.text = saved.password;
    state = state.copyWith(rememberMe: true);
  }

  bool validateFields() {
    String? emailError, passwordError;
    if (emailController.text.trim().isEmpty) {
      emailError = "Email is required";
    }
    else if (!RegExp(
        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(emailController.text.trim())) {
      emailError = "Enter valid email";
    }

    if (passwordController.text.trim().isEmpty) {
      passwordError = "Password is required";
    }
    else if (passwordController.text.trim().length < 6) {
      passwordError = "Minimum 6 characters required";
    }
    if (emailError != null || passwordError != null) {
      state = state.copyWith(emailError: emailError, passwordError: passwordError);
      return false;
    }
    state = state.copyWith(emailError: null, passwordError: null);
    return true;
  }

  Future<bool> loginUser() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      final response = await repository.login(
        email:    emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      print('[LoginVM] Full login response: $response');


      final token = response['token'] as String?;

      print('[LoginVM] token → $token');
      print('[LoginVM] userId → ${response['userId']}');
      print('[LoginVM] role → ${response['role']}');
      print('[LoginVM] qrCode present → ${response['qrCode'] != null}');

      if (token == null) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Token not found',
        );
        return false;
      }

      // final token    = response['token']  as String?;
      // final userJson = response['user']   as Map<String, dynamic>?;
      //
      // print('[LoginVM] token  → $token');
      // print('[LoginVM] userId → ${userJson?['id']}');
      // print('[LoginVM] qrCode present → ${userJson?['qrCode'] != null}');
      //
      // if (userJson == null) {
      //   state = state.copyWith(
      //       isLoading: false, errorMessage: 'Invalid server response.');
      //   return false;
      // }

      // ✅ Parse ALL fields from login response
   //   final user = UserModel.fromJson({...userJson, 'token': token});

      final user = UserModel.fromJson({...response,
        'token': token,
      });

      state = state.copyWith(isLoading: false, user: user, token: token);
      await SessionManager.saveUser(user);
      print('[LoginVM] SUCCESS — userId: ${user.id}, completion: ${(user.completionRatio * 100).toInt()}%');

      if (state.rememberMe) {
        await RememberMeManager.save(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      } else {
        await RememberMeManager.clear();
      }

      // Populate the wishlist's savedIds right away so bookmark icons
      // across the app reflect the real saved state immediately after
      // login, instead of staying empty until the user happens to open
      // "My Wishlist" or tap a bookmark first.
      if (user.id != null) {
        unawaited(
          _ref.read(wishlistViewModelProvider.notifier)
              .fetchWishlist(userId: user.id!),
        );
      }

      return true;

    } catch (e) {
      print('[LoginVM] ERROR: $e');
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  /// Called after a successful profile update — refreshes user in state
  void updateUser(UserModel updatedUser) {
    state = state.copyWith(user: updatedUser, token: state.token);
    print('[LoginVM] updateUser() — name: ${updatedUser.name}, qrCode updated: ${updatedUser.qrCode != null}');
  }

  /// Always clears the local session, even if the remote logout call fails.
  /// Returns false only to signal that failure to the caller (e.g. for a
  /// toast) — the user is still logged out locally either way.
  Future<bool> logout() async {
    final token = state.token;
    if (token == null) {
      await SessionManager.clear();
      _clearSession();
      return true;
    }
    state = state.copyWith(isLoggingOut: true);
    var remoteSucceeded = true;
    try {
      await repository.logout(token: token);
    } catch (e) {
      print('[LoginVM] logout ERROR: $e');
      remoteSucceeded = false;
    }
    await SessionManager.clear();
    _clearSession();
    return remoteSucceeded;
  }

  /// Verifies [password] with the server, then permanently deletes the
  /// account. Only the account record is removed — content the user
  /// created (exhibitions/companies/products) is left in place.
  Future<bool> deleteAccount({required String password}) async {
    try {
      state = state.copyWith(isDeletingAccount: true, errorMessage: null);

      await repository.deleteAccount(password: password);

      await SessionManager.clear();
      await RememberMeManager.clear();
      _clearSession();

      print('[LoginVM] Account deleted — session and remembered credentials cleared');
      return true;
    } catch (e) {
      print('[LoginVM] deleteAccount ERROR: $e');
      state = state.copyWith(
        isDeletingAccount: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  void _clearSession() {
    state = const LoginState();
    emailController.clear();
    passwordController.clear();
    // Re-apply remembered credentials (if any) so the login screen still
    // shows them after a normal logout — only account deletion clears them.
    _loadRememberedCredentials();
    print('[LoginVM] Session cleared');
  }
}

final loginRepositoryProvider =
Provider((ref) => LoginRepository(ref.read(apiClientProvider)));

final loginViewModelProvider =
StateNotifierProvider<LoginViewModel, LoginState>(
      (ref) => LoginViewModel(ref.read(loginRepositoryProvider), ref),
);