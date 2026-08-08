import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_sm_practise/features/terms_and_conditions/terms_model.dart';

class TermsNotifier extends AsyncNotifier<TermsModel> {
  static const _apiUrl = 'http://187.77.185.193:8001/api/allterms';

  @override
  Future<TermsModel> build() => _fetchTerms();

  Future<TermsModel> _fetchTerms() async {
    final response = await http.get(Uri.parse(_apiUrl));

    if (response.statusCode != 200) {
      throw Exception('Http ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final dataList = json['data'] as List<dynamic>;

    if (dataList.isEmpty) throw Exception('Empty data');

    return TermsModel.fromJson(dataList.first as Map<String, dynamic>);
  }
}

final termsProvider = AsyncNotifierProvider<TermsNotifier, TermsModel> (
  TermsNotifier.new,
);