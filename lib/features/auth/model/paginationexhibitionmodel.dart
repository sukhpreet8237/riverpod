import 'exhibition_model.dart';

class PaginatedExhibitionResponse {

  final List<Exhibition> data;
  final int page;
  final int totalPages;
  final int total;

  PaginatedExhibitionResponse({
    required this.data,
    required this.page,
    required this.totalPages,
    required this.total,
  });

  factory PaginatedExhibitionResponse.fromJson(
      Map<String,dynamic> json){

    return PaginatedExhibitionResponse(

      page: json["page"],

      totalPages: json["totalPages"],

      total: json["total"] ?? 0,

      data: (json["data"] as List)
          .map((e)=>Exhibition.fromJson(e))
          .toList(),

    );

  }

}