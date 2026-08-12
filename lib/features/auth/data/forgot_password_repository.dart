import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

/// Handles the two-step forgot-password flow. Uses its own [Dio] instance
/// (no auth interceptor) since the user isn't logged in yet at this point.
class ForgotPasswordRepository {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  )..interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (o) => print('[ForgotPasswordRepo] $o'),
      ),
    );

  /// POST ApiConstants.forgotPassword  body: x-www-form-urlencoded { email, newPass }
  Future<Map<String, dynamic>> sendOtp({
    required String email,
    required String newPass,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.forgotPassword,
        data: {'email': email, 'newPass': newPass},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  /// POST ApiConstants.verifyForgotPass  body: x-www-form-urlencoded { email, otp }
  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.verifyForgotPass,
        data: {'email': email, 'otp': otp},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw _handleError(e);
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout. Please try again.');
      case DioExceptionType.receiveTimeout:
        return Exception('Receive timeout. Please try again.');
      case DioExceptionType.connectionError:
        return Exception('Cannot reach server. Check your network connection.');
      case DioExceptionType.badResponse:
        final msg = e.response?.data is Map
            ? e.response?.data['message']
            : 'Server error ${e.response?.statusCode}';
        return Exception(msg ?? 'Server error.');
      default:
        return Exception(e.message ?? 'Unexpected network error.');
    }
  }
}
