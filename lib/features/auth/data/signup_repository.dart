// lib/features/auth/data/signup_repository.dart
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

class SignUpRepository {
  final ApiClient apiClient;

  SignUpRepository(this.apiClient);

  // Future<String> signUp({
  //   required String name,
  //   required String email,
  //   required String password,
  //   required String phone,
  //   required String country,
  //   required String state,
  //   required String city,
  // }) async {

  Future<String> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String country,
    required String state,
    required String city,
    required String role,
  }) async {

    final data = {
      'name': name,
      'email': email,
      'pass': password,
      'mobile_number': phone,
      'country': country,
      'state': state,
      'city': city,
      'role': role,
    };

    // final data = {
    //   'name': name,
    //   'email': email,
    //   'pass': password,
    //   'mobile_number': phone,
    //   'country': country,
    //   'state': state,
    //   'city': city,
    // };

    final response = await apiClient.post(ApiConstants.signUp, data);
    final responseData = response.data;

    if (response.statusCode == 201 &&
        responseData['success'] == true) {
      return responseData['userId']; // ✅ return userId

    } else if (responseData['message'] == "Allready user exist") {
      throw Exception("User already exists.");
    } else {
      throw Exception(responseData['message'] ?? "Signup failed.");
    }
  }
}

