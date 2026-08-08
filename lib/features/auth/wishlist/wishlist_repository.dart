// ============================================================
//  wishlist_repository.dart
//  Path: lib/features/wishlist/data/wishlist_repository.dart
//
//  Handles 3 APIs:
//  1. POST   /api/saveexhibitions/:userId   — save to wishlist
//  2. GET    /api/saveexhibitions/:userId   — fetch wishlist
//  3. DELETE /api/unsave/:userId            — remove from wishlist
// ============================================================

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';

class WishlistRepository {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  )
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
        requestBody:  true,
        responseBody: true,
        error:        true,
        logPrint:     (o) => print('[WishlistRepo] $o'),
      ),
    );

  // ──────────────────────────────────────────────────────
  // SAVE EXHIBITION  →  POST /api/saveexhibitions/:userId
  // Body: x-www-form-urlencoded  { id: exhibitionId }
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> saveExhibition({
    required String userId,
    required String exhibitionId,
  }) async {
    print('[WishlistRepo] saveExhibition → userId=$userId exhibitionId=$exhibitionId');
    try {
      final response = await _dio.post(
        '${ApiConstants.saveExhibitions}/$userId',
        data: {'id': exhibitionId},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      print('[WishlistRepo] saveExhibition response → ${response.data}');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      print('[WishlistRepo] saveExhibition ERROR → ${e.message} | ${e.response?.data}');
      throw _handleError(e);
    }
  }

  // ──────────────────────────────────────────────────────
  // FETCH WISHLIST  →  GET /api/saveexhibitions/:userId
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> fetchWishlist({
    required String userId,
  }) async {
    print('[WishlistRepo] fetchWishlist → userId=$userId');
    try {
      final response = await _dio.get(
        '${ApiConstants.saveExhibitions}/$userId',
      );
      print('[WishlistRepo] fetchWishlist response → ${response.data}');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      print('[WishlistRepo] fetchWishlist ERROR → ${e.message} | ${e.response?.data}');
      throw _handleError(e);
    }
  }

  // ──────────────────────────────────────────────────────
  // UNSAVE EXHIBITION  →  DELETE /api/unsave/:userId
  // Body: x-www-form-urlencoded  { id: wishlistDocId }
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> unsaveExhibition({
    required String userId,
    required String wishlistDocId,
  }) async {
    print('[WishlistRepo] unsaveExhibition → userId=$userId docId=$wishlistDocId');
    try {
      final response = await _dio.delete(
        '${ApiConstants.unsaveExhibition}/$userId',
        data: {'id': wishlistDocId},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      print('[WishlistRepo] unsaveExhibition response → ${response.data}');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      print('[WishlistRepo] unsaveExhibition ERROR → ${e.message} | ${e.response?.data}');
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