import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/update_role_model.dart';

class OrganiserRepository {
  final ApiClient apiClient;

  OrganiserRepository(this.apiClient);

  Future<UpdateRoleResponse> updateRole({
    required String userId,
    required String role,
  }) async {
    try {
      final response = await apiClient.putUrlEncoded(
        "${ApiConstants.updateRole}/$userId",
        {
          "role": role,
        },
      );

      final json = response.data as Map<String, dynamic>;

      if (json["success"] == true) {
        return UpdateRoleResponse.fromJson(json);
      }

      throw Exception(json["message"] ?? "Unable to update role");
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["message"] ??
            e.message ??
            "Unable to update role",
      );
    }
  }
}

final organiserRepositoryProvider = Provider<OrganiserRepository>(
      (ref) => OrganiserRepository(
    ref.read(apiClientProvider),
  ),
);