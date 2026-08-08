import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';

class SessionManager {
  static const _tokenKey = 'token';
  static const _userKey = 'user';

  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_tokenKey, user.token ?? '');

    await prefs.setString(
      _userKey,
      jsonEncode({
        "_id": user.id,
        "name": user.name,
        "email": user.email,
        "mobile_number": user.mobile,
        "country": user.country,
        "state": user.state,
        "city": user.city,
        "address": user.address,
        "pincode": user.pincode,
        "Designation": user.designation,
        "Company_name": user.companyName,
        "website": user.website,
        "Your_industry": user.yourIndustry,
        "products_your_looking_for": user.productsLookingFor,
        "how_do_know_about_us": user.howDoKnowAboutUs,
        "qrCode": user.qrCode,
        "role": user.role,
        "token": user.token,
      }),
    );
  }

  static Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    final json = prefs.getString(_userKey);

    if (json == null) return null;

    return UserModel.fromJson(jsonDecode(json));
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }
}