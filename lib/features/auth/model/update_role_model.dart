class UpdateRoleResponse {
  final bool success;
  final String message;
  final String role;

  UpdateRoleResponse({
    required this.success,
    required this.message,
    required this.role,
  });

  factory UpdateRoleResponse.fromJson(Map<String, dynamic> json) {
    return UpdateRoleResponse(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      role: json["data"]?["role"] ?? "",
    );
  }
}