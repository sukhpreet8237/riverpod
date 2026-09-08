// ============================================================
//  update_profile_repository.dart
//  Path: lib/features/auth/data/update_profile_repository.dart
//
//  PUT /app/profile_uppdate/:userId
//  Body: x-www-form-urlencoded (all profile fields)
// ============================================================

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';

class UpdateProfileRepository {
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
      logPrint: (o) => print('[UpdateProfileRepo] $o'),
    ),
  );

  Future<UserModel> updateProfile({
    required String userId,
    required String existingToken,
    required String existingQrCode,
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
    try {
      final response = await _dio.put(
        '${ApiConstants.updateQRProfile}/$userId',
        data: {
          'name': name,
          'mobile_number': mobileNumber,
          'country': country,
          'state': stateName, // ✅ FIXED
          'city': city,
          'Designation': designation,
          'Company_name': companyName,
          'address': address,
          'pincode': pincode,
          'website': website,
          'Your_industry': yourIndustry,
          'products_your_looking_for': productsLookingFor,
          'how_do_know_about_us': howDoKnowAboutUs,
        },
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          // This endpoint requires the caller's session — without this
          // header the backend rejected every request as unauthenticated.
          headers: {
            if (existingToken.isNotEmpty)
              'Authorization': 'Bearer $existingToken',
          },
        ),
      );

      final resData = response.data as Map<String, dynamic>;

      if (resData['success'] == true) {
        final data = resData['data'];
        return UserModel.fromUpdateJson(
          data,
          existingToken: existingToken,
          existingQrCode: existingQrCode,
        );
      }

      throw Exception(resData['message'] ?? 'Update failed');
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? e.message ?? 'Network error',
      );
    }
  }
}