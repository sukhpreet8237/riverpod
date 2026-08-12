import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchService {
  static const String _searchUrl = 'https://api.onexhib.com/api/search';

  Future<SearchResult> search(String keyword) async {
    final response = await http.post(
      Uri.parse(_searchUrl),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'keyword': keyword},
    ).timeout(const Duration(seconds: 12));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['success'] == true) {
        return SearchResult.fromJson(data['results']);
      }
    }
    throw Exception('Search failed');
  }
}

// ── Models ────────────────────────────────────────────────────

class SearchResult {
  final List<Map<String, dynamic>> exhibitions;
  final List<Map<String, dynamic>> companies;
  final List<Map<String, dynamic>> products;

  SearchResult({
    required this.exhibitions,
    required this.companies,
    required this.products,
  });

  bool get isEmpty => exhibitions.isEmpty && companies.isEmpty && products.isEmpty;

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return SearchResult(
      exhibitions: List<Map<String, dynamic>>.from(
          json['exhibitions'] ?? []),
      companies: List<Map<String, dynamic>>.from(
          json['companies'] ?? []),
      products: List<Map<String, dynamic>>.from(
          json['products'] ?? []),
    );
  }
}