// import 'package:riverpod_sm_practise/core/network/api_client.dart';
// import 'package:riverpod_sm_practise/core/network/api_constants.dart';
//
// class LoginRepository {
//   final ApiClient apiClient;
//   LoginRepository(this.apiClient);
//
//   Future<Map<String, dynamic>> login({
//     required String email,
//     required String password,
//   })
//   async {
//     final data = {
//       'email': email,
//       'pass': password,
//     };
//
//     final response = await apiClient.post(ApiConstants.login, data);
//      final responseData = response.data;
//     print("Base URL: ${apiClient.baseUrl}");
//      if (response.statusCode == 200 && responseData['message'] == "Login successful") {
//        return responseData;
//
//      } else {
//        throw Exception(responseData['message'] ?? "Invalid credentials");
//      }
//   }
// }




// ============================================================
//  login_repository.dart
//  Path: lib/features/auth/data/login_repository.dart
//
//  CHANGES:
//  1. login() returns full response map (token is inside it)
//  2. logout() added — sends Bearer token in Authorization header
// ============================================================

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

class LoginRepository {
  final ApiClient apiClient;
  LoginRepository(this.apiClient);

  // ──────────────────────────────────────────────────────
  // LOGIN
  // POST /app/login
  // Body: { email, pass }
  // Returns full response map including token
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final data = {
      'email': email,
      'pass':  password,
    };

    final response     = await apiClient.post(ApiConstants.login, data);
    final responseData = response.data as Map<String, dynamic>;

    print('[LoginRepo] login response → $responseData');

    if (response.statusCode == 200 &&
        responseData['message'] == 'Login successful.') {
      return responseData; // ✅ full map returned — token is inside
    } else {
      throw Exception(responseData['message'] ?? 'Invalid credentials');
    }
  }

  // ──────────────────────────────────────────────────────
  // LOGOUT
  // POST /app/logout
  // Header: Authorization: Bearer <token>
  // No body required
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> logout({required String token}) async {
    print('[LoginRepo] logout() called');

    try {
      final response = await apiClient.postWithHeaders(
        ApiConstants.logout,
        data: {},
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type':  'application/json',
        },
      );

      final responseData = response.data as Map<String, dynamic>;
      print('[LoginRepo] logout response → $responseData');
      return responseData;

    } on DioException catch (e) {
      print('[LoginRepo] logout DioError → ${e.message}');
      print('[LoginRepo] logout response body → ${e.response?.data}');
      throw Exception(
        e.response?.data is Map
            ? e.response?.data['message']
            : e.message ?? 'Logout failed.',
      );
    }
  }

  // ──────────────────────────────────────────────────────
  // DELETE ACCOUNT
  // DELETE /api/account
  // Header: Authorization: Bearer <token>  (auto-attached by ApiClient)
  // Body: { password }
  // ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> deleteAccount({required String password}) async {
    print('[LoginRepo] deleteAccount() called');

    final response = await apiClient.delete(
      ApiConstants.deleteAccount,
      data: {'password': password},
    );

    final responseData = response.data;
    print('[LoginRepo] deleteAccount response → $responseData');

    return responseData is Map<String, dynamic> ? responseData : {};
  }
}