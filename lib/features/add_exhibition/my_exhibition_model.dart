// class MyExhibition {
//   final String id;
//   final String exhibitionName;
//   final String exhibitionAddress;
//   final String category;
//
//   MyExhibition({
//     required this.id,
//     required this.exhibitionName,
//     required this.exhibitionAddress,
//     required this.category,
//   });
//
//   factory MyExhibition.fromJson(Map<String, dynamic> json) {
//     return MyExhibition(
//       id: json["_id"] ?? "",
//       exhibitionName: json["exhibition_name"] ?? "",
//       exhibitionAddress: json["exhibition_address"] ?? "",
//       category: json["category"] ?? "",
//     );
//   }
// }