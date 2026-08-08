// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/features/privacy_policy/privacy_policy_model.dart';
//
// final privacyPolicyProvider = StateProvider<PrivacyPolicyModel>((ref) {
//
//   return PrivacyPolicyModel(
//     title: "Privacy Policy for Onexhib",
//     effectiveDate: "17 March 2026",
//
//     sections: [
//       PrivacySection(
//         heading: "1. Information We Collect",
//         content: "We collect personal information such as name, email, phone number...",
//       ),
//       PrivacySection(
//         heading: "2. How we use Information",
//         content: "We use your data to manage accounts, improve services...",
//       ),
//       PrivacySection(
//         heading: "3. Sharing of Information",
//         content: "We may share information with exhibition organizers...",
//       ),
//     ],
//   );
// });
//
//
//






import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_sm_practise/features/privacy_policy/privacy_policy_model.dart';

class PrivacyPolicyNotifier extends AsyncNotifier<PrivacyPolicyModel> {
  static const _apiUrl = 'http://187.77.185.193:8001/api/getprivacy';

  @override
  Future<PrivacyPolicyModel> build() => _fetchPolicy();

  Future<PrivacyPolicyModel> _fetchPolicy() async {
    final response = await http.get(Uri.parse(_apiUrl));

    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final dataList = json['data'] as List<dynamic>;

    if (dataList.isEmpty) throw Exception('Empty data');

    return PrivacyPolicyModel.fromJson(dataList.first as Map<String, dynamic>);
  }
}

final privacyPolicyProvider =
AsyncNotifierProvider<PrivacyPolicyNotifier, PrivacyPolicyModel>(
  PrivacyPolicyNotifier.new,
);




