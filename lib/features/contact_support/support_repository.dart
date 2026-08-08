// ============================================================
//  support_repository.dart
//  Path: lib/features/support/data/support_repository.dart
//
//  POST /app/support
//  Body: x-www-form-urlencoded  { name, email, message }
// ============================================================

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

class SupportRepository {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  )..interceptors.add(
    LogInterceptor(
      requestBody:  true,
      responseBody: true,
      error:        true,
      logPrint:     (o) => print('[SupportRepo] $o'),
    ),
  );

  Future<Map<String, dynamic>> submitSupport({
    required String name,
    required String email,
    required String message,
  }) async {
    print('[SupportRepo] submitSupport() → name=$name email=$email');
    try {
      final response = await _dio.post(
        ApiConstants.support,
        data: {
          'name':    name,
          'email':   email,
          'message': message,
        },
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      final data = response.data as Map<String, dynamic>;
      print('[SupportRepo] response → $data');
      return data;
    } on DioException catch (e) {
      print('[SupportRepo] ERROR → ${e.message} | ${e.response?.data}');
      throw Exception(
        e.response?.data is Map
            ? e.response?.data['message']
            : e.message ?? 'Network error.',
      );
    }
  }
}