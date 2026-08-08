// ============================================================
//  exhibition_service_repository.dart
//  Path: lib/features/services/data/exhibition_service_repository.dart
//
//  API 1: GET /api/getexhibitionservice        — full list
//  API 2: GET /api/getexhibitionservicebyid/:id — single detail
// ============================================================

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_model.dart';

class ExhibitionServiceRepository {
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
      logPrint:     (o) => print('[ServiceRepo] $o'),
    ),
  );

  // ── FETCH ALL SERVICES ────────────────────────────────
  // GET /api/getexhibitionservice
  Future<List<ExhibitionService>> fetchServices() async {
    print('[ServiceRepo] fetchServices()');
    try {
      final response = await _dio.get(ApiConstants.exhibitionServices);
      final data     = response.data;

      if (data['success'] == true) {
        final list = data['data'] as List<dynamic>;
        return list
            .map((e) => ExhibitionService.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw Exception(data['message'] ?? 'Failed to load services.');
    } on DioException catch (e) {
      print('[ServiceRepo] fetchServices ERROR → ${e.message}');
      throw _handleError(e);
    }
  }

  // ── FETCH SERVICE DETAIL ──────────────────────────────
  // GET /api/getexhibitionservicebyid/:id
  Future<ExhibitionService> fetchServiceById(String id) async {
    print('[ServiceRepo] fetchServiceById() → id=$id');
    try {
      final response = await _dio.get(
          '${ApiConstants.exhibitionServiceById}/$id');
      final data = response.data;

      if (data['success'] == true) {
        return ExhibitionService.fromJson(
            data['data'] as Map<String, dynamic>);
      }
      throw Exception(data['message'] ?? 'Failed to load service detail.');
    } on DioException catch (e) {
      print('[ServiceRepo] fetchServiceById ERROR → ${e.message}');
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout. Please try again.');
      case DioExceptionType.receiveTimeout:
        return Exception('Receive timeout. Please try again.');
      case DioExceptionType.connectionError:
        return Exception('Cannot reach server. Check your network.');
      case DioExceptionType.badResponse:
        final msg = e.response?.data is Map
            ? e.response?.data['message']
            : 'Server error ${e.response?.statusCode}';
        return Exception(msg ?? 'Server error.');
      default:
        return Exception(e.message ?? 'Unexpected error.');
    }
  }
}