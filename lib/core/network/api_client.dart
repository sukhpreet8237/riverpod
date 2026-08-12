// ============================================================
//  api_client.dart
//  Path: lib/core/network/api_client.dart
//
//  CHANGE: Added postWithHeaders() method so logout can send
//  the Authorization: Bearer token in the request header.
//  Everything else is unchanged.
// ============================================================
//
// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'api_constants.dart';
//
// class ApiClient {
//   final Dio _dio;
//
//   ApiClient({String? baseUrl})
//       : _dio = Dio(BaseOptions(
//     baseUrl:        baseUrl ?? ApiConstants.baseApi,
//     connectTimeout: const Duration(seconds: 15),
//     receiveTimeout: const Duration(seconds: 15),
//     headers: {'Content-Type': 'application/json'},
//   )) {
//     _dio.interceptors.add(
//       LogInterceptor(
//         requestBody:   true,
//         responseBody:  true,
//         requestHeader: true,
//         error:         true,
//         logPrint:      (o) => print('[ApiClient] $o'),
//       ),
//     );
//   }
//
//   // ── Standard GET ────────────────────────────────────────
//   Future<Response> get(
//       String endpoint, {
//         Map<String, dynamic>? queryParameters,
//       }) async {
//     try {
//       return await _dio.get(endpoint, queryParameters: queryParameters);
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//   Future<Response> postUrlEncoded(
//       String endpoint,
//       Map<String, dynamic> data,
//       ) async {
//     try {
//       return await _dio.post(
//         endpoint,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//         ),
//       );
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//
//   Future<Response> putUrlEncoded(
//       String endpoint,
//       Map<String, dynamic> data,
//       ) async {
//     try {
//       return await _dio.put(
//         endpoint,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//         ),
//       );
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//   // ── Standard POST ───────────────────────────────────────
//   Future<Response> post(String endpoint, dynamic data) async {
//     try {
//       return await _dio.post(endpoint, data: data);
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//   // ── POST with custom headers ────────────────────────────
//   // Used by logout to pass:  Authorization: Bearer <token>
//   Future<Response> postWithHeaders(
//       String endpoint, {
//         dynamic data,
//         required Map<String, dynamic> headers,
//       }) async {
//     try {
//       return await _dio.post(
//         endpoint,
//         data:    data,
//         options: Options(headers: headers),
//       );
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//
//   Future<Response> postMultipart(
//       String endpoint, {
//         required FormData data,
//         required Map<String, dynamic> headers,
//       }) async {
//     try {
//       return await _dio.post(
//         endpoint,
//         data: data,
//         options: Options(
//           headers: headers,
//           contentType: "multipart/form-data",
//         ),
//       );
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//   // ── Error handler ───────────────────────────────────────
//   Exception _handleDioError(DioException e) {
//     if (e.type == DioExceptionType.connectionTimeout) {
//       return Exception('Connection timeout. Please try again.');
//     } else if (e.type == DioExceptionType.receiveTimeout) {
//       return Exception('Receive timeout. Please try again.');
//     } else if (e.type == DioExceptionType.connectionError) {
//       return Exception('Unable to connect to server. Check your network.');
//     } else {
//       final msg = e.response?.data is Map
//           ? e.response?.data['message']
//           : e.message;
//       return Exception(msg ?? 'Unexpected network error.');
//     }
//   }
//
//   String get baseUrl => _dio.options.baseUrl;
// }
//
// // ── Provider ────────────────────────────────────────────────
// final apiClientProvider = Provider<ApiClient>((_) => ApiClient());






import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';

import 'api_constants.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({String? baseUrl})
      : _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl ?? ApiConstants.baseApi,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  ) {
    /// Automatically attach Bearer Token to every request
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SessionManager.getToken();

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },
      ),
    );

    /// Logging
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (o) => print('[ApiClient] $o'),
      ),
    );
  }

  //==========================================================
  // GET
  //==========================================================

  Future<Response> get(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      return await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  //==========================================================
  // POST JSON
  //==========================================================

  Future<Response> post(
      String endpoint,
      dynamic data,
      ) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  //==========================================================
  // POST URL ENCODED
  //==========================================================

  Future<Response> postUrlEncoded(
      String endpoint,
      Map<String, dynamic> data,
      ) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
        ),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  //==========================================================
  // PUT URL ENCODED
  //==========================================================

  Future<Response> putUrlEncoded(
      String endpoint,
      Map<String, dynamic> data,
      ) async {
    try {
      return await _dio.put(
        endpoint,
        data: data,
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
        ),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  //==========================================================
  // POST WITH CUSTOM HEADERS
  //==========================================================

  Future<Response> postWithHeaders(
      String endpoint, {
        dynamic data,
        required Map<String, dynamic> headers,
      }) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        options: Options(
          headers: headers,
        ),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }


  Future<Response> delete(String endpoint, {dynamic data}) async {
    try {
      return await _dio.delete(endpoint, data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> putMultipart(
      String endpoint, {
        required FormData data,
        Map<String, dynamic>? headers,
      }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        options: Options(
          headers: headers,
          contentType: Headers.multipartFormDataContentType,
        ),
      );

      return response;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  //==========================================================
  // MULTIPART
  //==========================================================

  Future<Response> postMultipart(
      String endpoint, {
        required FormData data,
        Map<String, dynamic>? headers,
      }) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        options: Options(
          headers: headers,
          contentType: 'multipart/form-data',
        ),
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  //==========================================================
  // ERROR HANDLER
  //==========================================================

  Exception _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return Exception('Connection timeout. Please try again.');
    }

    if (e.type == DioExceptionType.receiveTimeout) {
      return Exception('Receive timeout. Please try again.');
    }

    if (e.type == DioExceptionType.connectionError) {
      return Exception('Unable to connect to server. Check your network.');
    }

    final message = e.response?.data is Map
        ? e.response?.data['message']
        : e.message;

    return Exception(message ?? 'Unexpected network error.');
  }

  String get baseUrl => _dio.options.baseUrl;
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});








