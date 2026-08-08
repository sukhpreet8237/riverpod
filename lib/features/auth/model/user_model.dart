// ============================================================
//  user_model.dart  (UPDATED)
//  Path: lib/features/auth/model/user_model.dart
//
//  ADDED: id field — the userId needed for all wishlist API calls.
//  Populate it from the login response.
// ============================================================
//
// class UserModel {
//   final String? id;     // ← userId from login response (_id field)
//   final String name;
//   final String email;
//   final String? mobile;
//   final String? token;
//
//   const UserModel({
//     this.id,
//     required this.name,
//     required this.email,
//     this.mobile,
//     this.token,
//   });
//
//   UserModel copyWith({
//     String? id,
//     String? name,
//     String? email,
//     String? mobile,
//     String? token,
//   }) =>
//       UserModel(
//         id:     id     ?? this.id,
//         name:   name   ?? this.name,
//         email:  email  ?? this.email,
//         mobile: mobile ?? this.mobile,
//         token:  token  ?? this.token,
//       );
//
//   factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
//     id:     json['id'],
//     name:   json['name']                      ?? '',
//     email:  json['email']                     ?? '',
//     mobile: json['mobile_number']?.toString(),
//     token:  json['token'],
//   );
// }







// ============================================================
//  user_model.dart  (UPDATED — all login response fields)
//  Path: lib/features/auth/model/user_model.dart
// ============================================================

class UserModel {
  final String? id;
  final String name;
  final String email;
  final String? mobile;
  final String? token;

  // ── Extended profile fields (from login + update response) ─
  final String? country;
  final String? state;
  final String? city;
  final String? address;
  final String? pincode;
  final String? designation;
  final String? companyName;
  final String? website;
  final String? yourIndustry;
  final String? productsLookingFor;
  final String? howDoKnowAboutUs;
  final String? qrCode;           // base64 QR — display only, never editable
  final String? role;

  const UserModel({
    this.id,
    required this.name,
    required this.email,
    this.mobile,
    this.token,
    this.country,
    this.state,
    this.city,
    this.address,
    this.pincode,
    this.designation,
    this.companyName,
    this.website,
    this.yourIndustry,
    this.productsLookingFor,
    this.howDoKnowAboutUs,
    this.qrCode,
    required this.role,
  });

  /// How complete is the profile? (0.0 – 1.0)
  double get completionRatio {
    final fields = [
      name.isNotEmpty,
      email.isNotEmpty,
      mobile?.isNotEmpty == true,
      country?.isNotEmpty == true,
      state?.isNotEmpty == true,
      city?.isNotEmpty == true,
      address?.isNotEmpty == true,
      pincode?.isNotEmpty == true,
      designation?.isNotEmpty == true,
      companyName?.isNotEmpty == true,
      website?.isNotEmpty == true,
      yourIndustry?.isNotEmpty == true,
      productsLookingFor?.isNotEmpty == true,
      howDoKnowAboutUs?.isNotEmpty == true,
    ];
    return fields.where((f) => f).length / fields.length;
  }

  bool get isProfileComplete => completionRatio >= 1.0;

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? mobile,
    String? token,
    String? country,
    String? state,
    String? city,
    String? address,
    String? pincode,
    String? designation,
    String? companyName,
    String? website,
    String? yourIndustry,
    String? productsLookingFor,
    String? howDoKnowAboutUs,
    String? qrCode,
    String? role,
  }) =>
      UserModel(
        id:                  id                  ?? this.id,
        name:                name                ?? this.name,
        email:               email               ?? this.email,
        mobile:              mobile              ?? this.mobile,
        token:               token               ?? this.token,
        country:             country             ?? this.country,
        state:               state               ?? this.state,
        city:                city                ?? this.city,
        address:             address             ?? this.address,
        pincode:             pincode             ?? this.pincode,
        designation:         designation         ?? this.designation,
        companyName:         companyName         ?? this.companyName,
        website:             website             ?? this.website,
        yourIndustry:        yourIndustry        ?? this.yourIndustry,
        productsLookingFor:  productsLookingFor  ?? this.productsLookingFor,
        howDoKnowAboutUs:    howDoKnowAboutUs    ?? this.howDoKnowAboutUs,
        qrCode:              qrCode              ?? this.qrCode, role: role ?? this.role,
      );

  // ── Parse from login response → response['user'] ──────────
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['_id'] ??
        json['id'] ??
        json['userId'],
    name:               json['name']                    ?? '',
    email:              json['email']                   ?? '',
    mobile:             json['mobile_number']?.toString(),
    token:              json['token'],
    country:            json['country'],
    state:              json['state'],
    city:               json['city'],
    address:            json['address'],
    pincode:            json['pincode']?.toString(),
    designation:        json['Designation'],
    companyName:        json['Company_name'],
    website:            json['website'],
    yourIndustry:       json['Your_industry'],
    productsLookingFor: json['products_your_looking_for'],
    howDoKnowAboutUs:   json['how_do_know_about_us'],
    qrCode:             json['qrCode'],
    role: json['role'] ?? 'visitor',
  );

  // ── Parse from update-profile response → response['data'] ─
  factory UserModel.fromUpdateJson(Map<String, dynamic> json,
      {String? existingToken, String? existingQrCode}) =>
      UserModel(
        id: json['_id'] ??
            json['id'] ??
            json['userId'],
        name:               json['name']                      ?? '',
        email:              json['email']                     ?? '',
        mobile:             json['mobile_number']?.toString(),
        token:              existingToken,   // token not re-issued on update
        country:            json['country'],
        state:              json['state'],
        city:               json['city'],
        address:            json['address'],
        pincode:            json['pincode']?.toString(),
        designation:        json['Designation'],
        companyName:        json['Company_name'],
        website:            json['website'],
        yourIndustry:       json['Your_industry'],
        productsLookingFor: json['products_your_looking_for'],
        howDoKnowAboutUs:   json['how_do_know_about_us'],
        // ✅ QR code updated from server response
        qrCode:             json['qrCode']   ?? existingQrCode, role: json['role'] ?? 'visitor',
      );
}