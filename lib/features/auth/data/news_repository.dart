import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/news_model.dart';

class NewsRepository {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: ApiConstants.baseApi),
  );

  Future<List<News>> fetchNews() async {
    final response = await _dio.get("/api/getnews");
    final List list = response.data['data'];

    return list.map((e) => News.fromJson(e)).toList();
  }
}