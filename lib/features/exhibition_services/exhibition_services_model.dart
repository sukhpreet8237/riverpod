// ============================================================
//  exhibition_service_model.dart
//  Path: lib/features/services/model/exhibition_service_model.dart
// ============================================================

class ServiceImage {
  final String url;
  final String publicId;

  const ServiceImage({required this.url, required this.publicId});

  factory ServiceImage.fromJson(Map<String, dynamic> json) => ServiceImage(
    url:      json['url']       ?? '',
    publicId: json['public_id'] ?? '',
  );
}

class ExhibitionService {
  final String id;
  final String fullName;
  final String serviceName;
  final String country;
  final String address;
  final String state;
  final String city;
  final String mobileNumber;
  final ServiceImage? image;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ExhibitionService({
    required this.id,
    required this.fullName,
    required this.serviceName,
    required this.country,
    required this.address,
    required this.state,
    required this.city,
    required this.mobileNumber,
    required this.createdAt,
    required this.updatedAt,
    this.image,
  });

  factory ExhibitionService.fromJson(Map<String, dynamic> json) =>
      ExhibitionService(
        id:           json['_id']           ?? '',
        fullName:     json['full_name']      ?? '',
        serviceName:  json['service_name']   ?? '',
        country:      json['country']        ?? '',
        address:      json['address']        ?? '',
        state:        json['state']          ?? '',
        city:         json['city']           ?? '',
        mobileNumber: json['mobile_number']?.toString() ?? '',
        image:        json['image'] != null
            ? ServiceImage.fromJson(json['image'] as Map<String, dynamic>)
            : null,
        createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
        updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      );
}