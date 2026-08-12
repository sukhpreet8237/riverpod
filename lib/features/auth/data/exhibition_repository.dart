import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

import '../model/exhibition_model.dart';
import '../model/paginationexhibitionmodel.dart';

class ExhibitionRepository {
  final ApiClient _apiClient;

  ExhibitionRepository(this._apiClient);

  /// ---------------- UPCOMING ----------------

  Future<PaginatedExhibitionResponse> fetchUpcoming({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      "${ApiConstants.upcomingEndpoint}?page=$page&limit=$limit",
    );

    return PaginatedExhibitionResponse.fromJson(response.data);
  }

  /// ---------------- ONGOING ----------------

  Future<PaginatedExhibitionResponse> fetchOngoing({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      "${ApiConstants.ongoingEndpoint}?page=$page&limit=$limit",
    );

    return PaginatedExhibitionResponse.fromJson(response.data);
  }

  /// ---------------- PREVIOUS ----------------

  Future<PaginatedExhibitionResponse> fetchPrevious({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      "${ApiConstants.previousEndpoint}?page=$page&limit=$limit",
    );

    return PaginatedExhibitionResponse.fromJson(response.data);
  }

  /// ---------------- DETAILS ----------------

  Future<Exhibition> fetchExhibitionDetail(String id) async {
    final response = await _apiClient.post(
      ApiConstants.exhibitiondetail,
      {"id": id},
    );

    return Exhibition.fromJson(response.data);
  }

  /// ---------------- FILTER ----------------

  /// Filters progressively — only the fields that are provided are sent,
  /// so selecting country-only, country+state, or all three each narrow
  /// the results by exactly what was selected.
  Future<List<Exhibition>> filterExhibitions({
    required String country,
    String? state,
    String? city,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.filterExhibitions,
      {
        "country": country,
        if (state != null && state.isNotEmpty) "state": state,
        if (city != null && city.isNotEmpty) "city": city,
      },
    );

    final List data = response.data["data"];

    return data.map((e) => Exhibition.fromJson(e)).toList();
  }

  Future<List<Exhibition>> searchUpcoming(String keyword) async {
    final response = await _apiClient.get(
      "${ApiConstants.upcomingSearchEndpoint}?search=$keyword",
    );

    final List data = response.data["data"];

    return data.map((e) => Exhibition.fromJson(e)).toList();
  }

  Future<List<Exhibition>> searchOngoing(String keyword) async {
    final response = await _apiClient.get(
      "${ApiConstants.ongoingSearchEndpoint}?search=$keyword",
    );

    final List data = response.data["data"];

    return data.map((e) => Exhibition.fromJson(e)).toList();
  }

  Future<List<Exhibition>> searchPrevious(String keyword) async {
    final response = await _apiClient.get(
      "${ApiConstants.previousSearchEndpoint}?search=$keyword",
    );

    final List data = response.data["data"];

    return data.map((e) => Exhibition.fromJson(e)).toList();
  }

  /// ---------------- THIS WEEK ----------------

  Future<PaginatedExhibitionResponse> fetchThisWeek({
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      "${ApiConstants.thisWeekExhibitions}?page=$page&limit=$limit",
    );

    return PaginatedExhibitionResponse.fromJson(response.data);
  }

  /// ---------------- MONTHLY ----------------

  Future<PaginatedExhibitionResponse> fetchMonthly({
    required int month,
    required int year,
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _apiClient.get(
      "${ApiConstants.monthlyExhibitions}?month=$month&year=$year&page=$page&limit=$limit",
    );

    return PaginatedExhibitionResponse.fromJson(response.data);
  }

}



// import '../../../core/network/api_client.dart';
// import '../../../core/network/api_constants.dart';
// import '../model/exhibition_model.dart';
//
// class ExhibitionRepository {
//   final ApiClient _apiClient;
//   ExhibitionRepository(this._apiClient);
//
//   /// GET: Exhibition List
//   // Future<List<Exhibition>> fetchExhibitions() async {
//   //   final response = await _apiClient.get(ApiConstants.exhibitionsEndpoint);
//   //
//   //   print("Response Type : ${response.data.runtimeType}");
//   //   print("Response      : ${response.data}");
//   //   print("Success       : ${response.data["success"]}");
//   //   print("Data          : ${response.data["data"]}");
//   //   print("Data Type     : ${response.data["data"].runtimeType}");
//   //   print("Length        : ${response.data["data"].length}");
//   //
//   //   final List<dynamic> list = response.data["data"];
//   //
//   //   print("List Length = ${list.length}");
//   //
//   //   return list.map((e) {
//   //     print(e);
//   //     return Exhibition.fromJson(e);
//   //   }).toList();
//   // }
//
//
//
//
//   Future<List<Exhibition>> fetchUpcoming({
//     int page = 1,
//     int limit = 20,
//   }) async {
//
//     final response = await _apiClient.get(
//       "${ApiConstants.upcomingEndpoint}?page=$page&limit=$limit",
//     );
//
//     final List data = response.data["data"];
//
//     return data.map((e) => Exhibition.fromJson(e)).toList();
//   }
//
//
//   Future<List<Exhibition>> fetchOngoing({
//     int page = 1,
//     int limit = 20,
//   }) async {
//
//     final response = await _apiClient.get(
//       "${ApiConstants.ongoingEndpoint}?page=$page&limit=$limit",
//     );
//
//     final List data = response.data["data"];
//
//     return data.map((e) => Exhibition.fromJson(e)).toList();
//   }
//
//   Future<List<Exhibition>> fetchPrevious({
//     int page = 1,
//     int limit = 20,
//   }) async {
//
//     final response = await _apiClient.get(
//       "${ApiConstants.previousEndpoint}?page=$page&limit=$limit",
//     );
//
//     final List data = response.data["data"];
//
//     return data.map((e) => Exhibition.fromJson(e)).toList();
//   }
//
//
//
//   /// POST: Exhibition Detail
//   Future<Exhibition> fetchExhibitionDetail(String id) async {
//     final response = await _apiClient.post(
//       ApiConstants.exhibitiondetail,
//       {"id": id},
//     );
//     return Exhibition.fromJson(response.data);
//   }
//
//   Future<List<Exhibition>> filterExhibitions({
//     required String country,
//     required String state,
//     required String city,
//   }) async {
//
//     final response = await _apiClient.post(
//       ApiConstants.filterExhibitions,
//       {
//         "country": country,
//         "state": state,
//         "city": city,
//       },
//     );
//
//     final data = response.data["data"] as List;
//
//     return data.map((e) => Exhibition.fromJson(e)).toList();
//   }
// }
