// ============================================================
//  profile_repository.dart
//  Path: lib/features/auth/data/profile_repository.dart
//
//  BUGS FIXED:
//  1. FormData does NOT work with x-www-form-urlencoded — changed to Map
//  2. contentType was wrong — Dio handles it automatically with a Map
//  3. Added LogInterceptor so you can SEE requests/responses in console
//  4. Full URL used directly — no baseUrl confusion
// ============================================================

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';

class ProfileRepository {

  // ── Dio instance with logging ──────────────────────────
  // IMPORTANT: LogInterceptor prints every request + response to console.
  // This is why nothing was showing — you had no logger attached.
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      // Do NOT set a baseUrl here — we pass full URLs in each call
    ),
  )
    // ✅ FIX: this Dio instance never attached the session token, so every
    // call (including updateProfile) hit the server unauthenticated and
    // got back 401 "Not logged in" regardless of the user's actual session.
    // Mirror ApiClient's interceptor so the Bearer token is sent here too.
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SessionManager.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    )
    ..interceptors.add(
      LogInterceptor(
        requestBody:  true,   // prints what we SEND
        responseBody: true,   // prints what server RETURNS
        requestHeader: true,
        error: true,
        logPrint: (o) => print('[ProfileRepo] $o'),  // visible in console
      ),
    );

  // ──────────────────────────────────────────────────────
  // UPDATE PROFILE
  // POST http://187.77.185.193:8001/api/app/update-profile
  // Body: x-www-form-urlencoded  { name, email, phone? }
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> updateProfile({
    required String name,
    required String email,
    String? phone,
  }) async {
    print('[ProfileRepo] updateProfile called → name=$name email=$email phone=$phone');

    try {
      // ✅ FIX: Use a plain Map<String, String> — NOT FormData
      // FormData sends multipart/form-data which the server rejects.
      // A plain Map with the urlencoded contentType sends the correct format.
      final Map<String, dynamic> body = {
        'name':  name,
        'email': email,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
      };

      final response = await _dio.post(
        ApiConstants.updateProfile,   // full URL
        data: body,
        options: Options(
          contentType: Headers.formUrlEncodedContentType, // ✅ correct constant
        ),
      );

      print('[ProfileRepo] updateProfile response → ${response.data}');
      return response.data as Map<String, dynamic>;

    } on DioException catch (e) {
      print('[ProfileRepo] updateProfile ERROR → ${e.message}');
      print('[ProfileRepo] response body   → ${e.response?.data}');
      throw _handleError(e);
    } catch (e) {
      print('[ProfileRepo] updateProfile UNEXPECTED → $e');
      throw Exception('Unexpected error: $e');
    }
  }

  // ──────────────────────────────────────────────────────
  // SEND FORGOT-PASSWORD OTP
  // POST http://187.77.185.193:8001/api/app/forgot-password
  // Body: x-www-form-urlencoded  { email, newPass }
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> sendForgotPasswordOtp({
    required String email,
    required String newPass,
  }) async {
    print('[ProfileRepo] sendForgotPasswordOtp called → email=$email');

    try {
      final response = await _dio.post(
        ApiConstants.forgotPassword,
        data: {
          'email':   email,
          'newPass': newPass,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType, // ✅ correct
        ),
      );

      print('[ProfileRepo] sendOtp response → ${response.data}');
      return response.data as Map<String, dynamic>;

    } on DioException catch (e) {
      print('[ProfileRepo] sendOtp ERROR → ${e.message}');
      print('[ProfileRepo] response body → ${e.response?.data}');
      throw _handleError(e);
    } catch (e) {
      print('[ProfileRepo] sendOtp UNEXPECTED → $e');
      throw Exception('Unexpected error: $e');
    }
  }

  // ──────────────────────────────────────────────────────
  // VERIFY OTP & COMPLETE RESET
  // POST http://187.77.185.193:8001/api/app/verify-forgot-password
  // Body: x-www-form-urlencoded  { email, otp }
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  }) async {
    print('[ProfileRepo] verifyForgotPasswordOtp called → email=$email otp=$otp');

    try {
      final response = await _dio.post(
        ApiConstants.verifyForgotPass,
        data: {
          'email': email,
          'otp':   otp,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType, // ✅ correct
        ),
      );

      print('[ProfileRepo] verifyOtp response → ${response.data}');
      return response.data as Map<String, dynamic>;

    } on DioException catch (e) {
      print('[ProfileRepo] verifyOtp ERROR → ${e.message}');
      print('[ProfileRepo] response body → ${e.response?.data}');
      throw _handleError(e);
    } catch (e) {
      print('[ProfileRepo] verifyOtp UNEXPECTED → $e');
      throw Exception('Unexpected error: $e');
    }
  }

  // ──────────────────────────────────────────────────────
  // ERROR HANDLER
  // ──────────────────────────────────────────────────────
  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout. Please try again.');
      case DioExceptionType.receiveTimeout:
        return Exception('Receive timeout. Please try again.');
      case DioExceptionType.connectionError:
        return Exception('Cannot reach server. Check your network or server IP.');
      case DioExceptionType.badResponse:
      // Server replied but with an error status (4xx, 5xx)
        final msg = e.response?.data is Map
            ? e.response?.data['message']
            : 'Server error ${e.response?.statusCode}';
        return Exception(msg ?? 'Server error.');
      default:
        return Exception(e.message ?? 'Unexpected network error.');
    }
  }
}