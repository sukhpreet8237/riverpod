import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';

class EmailVerificationState {
  final bool isLoading;
  final String otp;
  final String? errorMessage;
  final UserModel? user;

  const EmailVerificationState({
    this.isLoading = false,
    this.otp = '',
    this.errorMessage,
    this.user,
  });

  EmailVerificationState copyWith({
    bool? isLoading,
    String? otp,
    String? errorMessage,
    UserModel? user,
  }) {
    return EmailVerificationState(
      isLoading: isLoading ?? this.isLoading,
      otp: otp ?? this.otp,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }
}

class EmailVerificationViewModel
    extends StateNotifier<EmailVerificationState> {
  EmailVerificationViewModel() : super(const EmailVerificationState());

  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
  ));

  /// Update OTP value when user types
  void onOtpChanged(String value) {
    state = state.copyWith(otp: value);
  }

  /// Verify OTP with backend
  Future<bool> verifyOtp({
    required String otp,
    required String userId,
    required String email,
  }) async {
    // ✅ Validate OTP before making API call
    if (otp.isEmpty || otp.length < 6) {
      state = state.copyWith(
        errorMessage: "Please enter a valid 6-digit OTP",
      );
      return false;
    }

    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      // ✅ Send as x-www-form-urlencoded
      final formData = {
        'otp': int.tryParse(otp) ?? 0,
        'userId': userId,
      };

      print('[OTP] Sending → otp: $otp | userId: $userId');

      final response = await _dio.post(
        ApiConstants.verifyOtp,
        data: formData,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
        ),
      );

      print('[OTP] Status code: ${response.statusCode}');
      print('[OTP] Response data: ${response.data}');

      final rawData = response.data;

      // ✅ Safely decode if response comes as String
      final Map<String, dynamic> data =
      rawData is String ? _safeDecodeJson(rawData) : rawData;

      // ✅ FIXED: Check 'success' field — NOT 'finalresult.isapproved'
      // Your API returns: { "success": true, "message": "Account verified successfully!", "token": "..." }
      if (response.statusCode == 200 && data['success'] == true) {
        print('[OTP] Verification SUCCESS');

        // ✅ Persist the session so the app doesn't think we're logged
        // out the moment we hit an authenticated screen (e.g. Profile).
        final user = UserModel.fromJson({
          'userId': userId,
          'email': email,
          ...data,
        });
        await SessionManager.saveUser(user);

        state = state.copyWith(isLoading: false, user: user);
        return true;
      } else {
        final errMsg = data['message'] ?? "OTP verification failed";
        print('[OTP] Verification FAILED: $errMsg');
        state = state.copyWith(
          isLoading: false,
          errorMessage: errMsg,
        );
        return false;
      }
    } on DioException catch (e) {
      print('[OTP] DioException: ${e.message}');
      print('[OTP] Response: ${e.response?.data}');

      final msg = e.response?.data is Map
          ? e.response?.data['message']
          : "Failed to verify OTP. Please check your connection.";

      state = state.copyWith(isLoading: false, errorMessage: msg);
      return false;
    } catch (e) {
      print('[OTP] Unexpected error: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: "Unexpected error: $e",
      );
      return false;
    }
  }

  /// Helper: safely decode JSON string to Map
  Map<String, dynamic> _safeDecodeJson(String source) {
    try {
      return Map<String, dynamic>.from(jsonDecode(source));
    } catch (_) {
      return {};
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final emailVerificationProvider =
StateNotifierProvider<EmailVerificationViewModel, EmailVerificationState>(
      (ref) => EmailVerificationViewModel(),
);




// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/core/network/api_constants.dart';
//
//
// class EmailVerificationState {
//   final bool isLoading;
//   final String otp;
//   final String? errorMessage;
//
//   const EmailVerificationState({
//     this.isLoading = false,
//     this.otp = '',
//     this.errorMessage,
//   });
//
//   EmailVerificationState copyWith({
//     bool? isLoading,
//     String? otp,
//     String? errorMessage,
//   }) {
//     return EmailVerificationState(
//       isLoading: isLoading ?? this.isLoading,
//       otp: otp ?? this.otp,
//       errorMessage: errorMessage,
//     );
//   }
// }
//
// class EmailVerificationViewModel extends StateNotifier<EmailVerificationState> {
//   EmailVerificationViewModel() : super(const EmailVerificationState());
//
//   final Dio _dio = Dio(BaseOptions(
//     connectTimeout: const Duration(seconds: 10),
//     receiveTimeout: const Duration(seconds: 10),
//     headers: {'Content-Type': 'application/x-www-form-urlencoded'},
//   ));
//
//   /// ✅ Update OTP value when user types
//   void onOtpChanged(String value) {
//     state = state.copyWith(otp: value);
//   }
//
//   /// ✅ Verify OTP with backend
//  //  Future<bool> verifyOtp(String otp) async {
//  //    if (otp.isEmpty || otp.length < 6) {
//  //      state = state.copyWith(errorMessage: "Please enter a valid 6-digit OTP");
//  //      return false;
//  //    }
//  //
//  //    try {
//  //      state = state.copyWith(isLoading: true, errorMessage: null);
//  //
//  //      final formData = FormData.fromMap({
//  //        'otp': int.tryParse(otp) ?? 0,
//  //      });
//  //      print("123456");
//  //      final response = await _dio.post(ApiConstants.verifyOtp, data: formData);
//  // print("123456${response}");
//  //
//  //      if (response.statusCode == 200) {
//  //        final rawData = response.data;
//  //
//  //        // ✅ Ensure response is decoded properly
//  //        final Map<String, dynamic> data =
//  //        rawData is String ? _safeDecodeJson(rawData) : rawData;
//  //
//  //        // final result = data['finalresult'];
//  //        // final bool isApproved = result is Map && result['isapproved'] == true;
//  //
//  //        final result = data['finalresult'];
//  //        final bool isApproved =
//  //            result is Map && (result['isapproved'] == true || result['isapproved'] == "true");
//  //
//  //
//  //        if (isApproved) {
//  //          state = state.copyWith(isLoading: false);
//  //          return true;
//  //        } else {
//  //          state = state.copyWith(
//  //            isLoading: false,
//  //            errorMessage: data['message'] ?? "OTP not approved",
//  //          );
//  //          return false;
//  //        }
//  //      } else {
//  //        print("sdceasvegrsdb${response.statusCode}");
//  //        state = state.copyWith(
//  //          isLoading: false,
//  //          errorMessage: "Unexpected server response: ${response.statusCode}",
//  //        );
//  //        return false;
//  //      }
//  //    } on DioException catch (e) {
//  //
//  //      final msg = e.response?.data is Map
//  //          ? e.response?.data['message']
//  //          : "Failed to verify OTP. Please check your connection.";
//  //      state = state.copyWith(isLoading: false, errorMessage: msg);
//  //      print("object${msg}");
//  //      return false;
//  //    } catch (e) {
//  //      state = state.copyWith(
//  //        isLoading: false,
//  //        errorMessage: "Unexpected error: $e",
//  //      );
//  //      return false;
//  //    }
//  //  }
//
//     Future<bool> verifyOtp({
//       required String otp,
//       required String userId,
//     }) async {
//     if (otp.isEmpty || otp.length < 6) {
//       state = state.copyWith(errorMessage: "Please enter a valid 6-digit OTP");
//       return false;
//     }
//  print("object");
//     try {
//       state = state.copyWith(isLoading: true, errorMessage: null);
//
//       // ✅ Send as x-www-form-urlencoded
//       final data = {
//         'otp': int.tryParse(otp) ?? 0,
//         'userId': userId, // ✅ MUST ADD
//       };
//
//       final response = await _dio.post(
//         ApiConstants.verifyOtp,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType, // sets application/x-www-form-urlencoded
//         ),
//       );
//
//        print("1234567${response}");
//       if (response.statusCode == 200) {
//         final rawData = response.data;
//
//         // ✅ Ensure response is decoded properly
//         final Map<String, dynamic> data =
//         rawData is String ? _safeDecodeJson(rawData) : rawData;
//
//         final result = data['finalresult'];
//         final bool isApproved =
//             result is Map && (result['isapproved'] == true || result['isapproved'] == "true");
//
//         if (isApproved) {
//           state = state.copyWith(isLoading: false);
//           return true;
//         } else {
//           state = state.copyWith(
//             isLoading: false,
//             errorMessage: data['message'] ?? "OTP not approved",
//           );
//           return false;
//         }
//       } else {
//         state = state.copyWith(
//           isLoading: false,
//           errorMessage: "Unexpected server response: ${response.statusCode}",
//         );
//         return false;
//       }
//     } on DioException catch (e) {
//       final msg = e.response?.data is Map
//           ? e.response?.data['message']
//           : "Failed to verify OTP. Please check your connection.";
//       state = state.copyWith(isLoading: false, errorMessage: msg);
//       return false;
//     } catch (e) {
//       state = state.copyWith(
//         isLoading: false,
//         errorMessage: "Unexpected error: $e",
//       );
//       return false;
//     }
//   }
//
//
//   /// ✅ Helper: safely decode JSON if needed
//   Map<String, dynamic> _safeDecodeJson(String source) {
//     try {
//       return Map<String, dynamic>.from(jsonDecode(source));
//     } catch (_) {
//       return {};
//     }
//   }
//
//
//   void clearError() {
//     state = state.copyWith(errorMessage: null);
//   }
// }
//
// final emailVerificationProvider = StateNotifierProvider<EmailVerificationViewModel, EmailVerificationState>(
//       (ref) => EmailVerificationViewModel(),
// );
