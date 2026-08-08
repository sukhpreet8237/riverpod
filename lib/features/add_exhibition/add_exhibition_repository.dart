import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/my_exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import '../../../core/network/api_client.dart';
import 'package:path/path.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_model.dart';

class AddExhibitionRepository {
  final ApiClient apiClient;

  AddExhibitionRepository(this.apiClient);

  Future<Response> addExhibition({
    required String token,
    required AddExhibitionModel exhibition,
  }) async {
    final formData = FormData();

    // ---------------- Text Fields ----------------

    formData.fields.addAll([
      MapEntry("exhibition_name", exhibition.exhibitionName),
      MapEntry("exhibition_address", exhibition.exhibitionAddress),
      MapEntry("category", exhibition.category),
      MapEntry("venue", exhibition.venue),

      MapEntry(
        "starting_date",
        exhibition.startingDate?.toIso8601String().split("T").first ?? "",
      ),

      MapEntry(
        "ending_date",
        exhibition.endingDate?.toIso8601String().split("T").first ?? "",
      ),

      MapEntry("email", exhibition.email),

      MapEntry("about_exhibition", exhibition.aboutExhibition),

      MapEntry("speakers", exhibition.speakers),

      MapEntry("session", exhibition.session),

      MapEntry("sponsor", exhibition.sponsor),

      MapEntry("privacy_policy", exhibition.privacyPolicy),

      MapEntry("partners", exhibition.partners),

      MapEntry("terms_of_service", exhibition.termsOfService),

      MapEntry("country", exhibition.country),

      MapEntry("state", exhibition.state),

      MapEntry("city", exhibition.city),

      MapEntry("about_organiser", exhibition.aboutOrganiser),

      MapEntry("why_Exhibit", exhibition.whyExhibit),

      MapEntry("why_visit", exhibition.whyVisit),
    ]);

    // ---------------- Exhibition Image ----------------

    if (exhibition.exhibitionImage != null) {
      formData.files.add(
        MapEntry(
          "exhibition_image",
          await MultipartFile.fromFile(
            exhibition.exhibitionImage!.path,
            filename: basename(exhibition.exhibitionImage!.path),
          ),
        ),
      );
    }

    // ---------------- Layout ----------------

    if (exhibition.layout != null) {
      formData.files.add(
        MapEntry(
          "layout",
          await MultipartFile.fromFile(
            exhibition.layout!.path,
            filename: basename(exhibition.layout!.path),
          ),
        ),
      );
    }

    // ---------------- Brochure ----------------

    if (exhibition.exhibitionBrochure != null) {
      formData.files.add(
        MapEntry(
          "Exhibition_Brochure",
          await MultipartFile.fromFile(
            exhibition.exhibitionBrochure!.path,
            filename: basename(exhibition.exhibitionBrochure!.path),
          ),
        ),
      );
    }

    print("========== FORM DATA ==========");

    for (final field in formData.fields) {
      print("${field.key} : ${field.value}");
    }

    for (final file in formData.files) {
      print("${file.key} : ${file.value.filename}");
    }

    print("===============================");

    final response = await apiClient.postMultipart(
      "/api/exhibition",
      data: formData,
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    print("Status Code : ${response.statusCode}");
    print("Response : ${response.data}");

    return response;
  }

  Future<List<Exhibition>> fetchMyExhibitions() async {

    final response = await apiClient.get(
      "/api/exhibition/details",
    );

    final List data = response.data["data"];

    return data
        .map((e) => Exhibition.fromJson(e))
        .toList();
  }


  Future<Response> updateExhibition({
    required String token,
    required String exhibitionId,
    required AddExhibitionModel exhibition,
  }) async {
    final formData = FormData();

    formData.fields.addAll([
      MapEntry("exhibition_name", exhibition.exhibitionName),
      MapEntry("exhibition_address", exhibition.exhibitionAddress),
      MapEntry("category", exhibition.category),
      MapEntry("venue", exhibition.venue),

      MapEntry(
        "starting_date",
        exhibition.startingDate?.toIso8601String().split("T").first ?? "",
      ),

      MapEntry(
        "ending_date",
        exhibition.endingDate?.toIso8601String().split("T").first ?? "",
      ),

      MapEntry("email", exhibition.email),
      MapEntry("about_exhibition", exhibition.aboutExhibition),
      MapEntry("speakers", exhibition.speakers),
      MapEntry("session", exhibition.session),
      MapEntry("sponsor", exhibition.sponsor),
      MapEntry("privacy_policy", exhibition.privacyPolicy),
      MapEntry("partners", exhibition.partners),
      MapEntry("terms_of_service", exhibition.termsOfService),
      MapEntry("country", exhibition.country),
      MapEntry("state", exhibition.state),
      MapEntry("city", exhibition.city),
      MapEntry("about_organiser", exhibition.aboutOrganiser),
      MapEntry("why_Exhibit", exhibition.whyExhibit),
      MapEntry("why_visit", exhibition.whyVisit),
    ]);

    if (exhibition.exhibitionImage != null) {
      formData.files.add(
        MapEntry(
          "exhibition_image",
          await MultipartFile.fromFile(
            exhibition.exhibitionImage!.path,
            filename: basename(exhibition.exhibitionImage!.path),
          ),
        ),
      );
    }

    if (exhibition.layout != null) {
      formData.files.add(
        MapEntry(
          "layout",
          await MultipartFile.fromFile(
            exhibition.layout!.path,
            filename: basename(exhibition.layout!.path),
          ),
        ),
      );
    }

    if (exhibition.exhibitionBrochure != null) {
      formData.files.add(
        MapEntry(
          "Exhibition_Brochure",
          await MultipartFile.fromFile(
            exhibition.exhibitionBrochure!.path,
            filename: basename(exhibition.exhibitionBrochure!.path),
          ),
        ),
      );
    }

    print("========== UPDATE FIELDS ==========");
    for (final field in formData.fields) {
      print("123455${field.key} : ${field.value}");
    }

    print("========== UPDATE FILES ==========");
    for (final file in formData.files) {
      print("678900${file.key} : ${file.value.filename}");
    }

    return await apiClient.putMultipart(
      "/api/exhibition/upload/$exhibitionId",
      data: formData,
      headers: {
        "Authorization": "Bearer $token",
      },
    );
  }

  Future<void> deleteExhibition(String exhibitionId) async {
    await apiClient.delete(
      "/api/delete/exhibition/$exhibitionId",
    );
  }

}