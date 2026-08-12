// class ApiConstants {
//   // static const String baseUrl = "http://localhost:8000";
//
//  // static const String host = "http://10.0.2.2:8000";
//
//  // static const String host = "https://onexhib-backend.vercel.app";
//
//   static const String host = "http://187.77.185.193:8001";
//
//   // API base
//   static const String baseApi = "$host"; // e.g. http://10.0.2.2:8000
//   static const String exhibitionsEndpoint = "$baseApi/api/admin/exhibition";
//
//   static const String exhibitiondetail = "$baseApi/api/findexhibition";
//   static const String companylist = "$baseApi/api/company/";
//
//   static const String companydetail = "$baseApi/api/company/addproduct/";
//   static const String productlist = "$baseApi/api/product/";
//   static const String productdetail = "$baseApi/api/product/detail/";
//
//   // Endpoints
//   static const String signUp = "/app/signup";
//   // static const String verifyOtp = "/app/otp";
//   static const String verifyOtp = "$baseApi/app/otp";
//   static const String login = "/app/login";
//
//   // Exhibitions list by location
//   static const String filterExhibitions = "$baseApi/api/filter";
//
//
//   // location APIs
//   static const String countries = "$baseApi/locations/countries";
//   static const String states = "$baseApi/locations/states/";
//   static const String cities = "$baseApi/locations/cities/";
//
//   // If images are served from root, you can construct media URLs by prefixing host:
//   static String mediaUrl(String path) {
//     if (path == null) return "";
//     // Convert Windows backslashes to forward slashes and remove leading slashes
//     final cleaned = path.replaceAll(r"\", "/").replaceAll("//", "/");
//     return "$host/$cleaned";
//   }
// }









// ============================================================
//  api_constants.dart  (UPDATED)
//  Path: lib/core/network/api_constants.dart
//
//  Add the 3 new profile endpoints below to your existing file.
// ============================================================

class ApiConstants {
  //static const String host    = "http://187.77.185.193:8001";
 // static const String host    = "http://187.127.135.28:8001";

  static const String host    = "https://api.onexhib.com";
  static const String baseApi = host;

  /// POST /app/support  body: { name, email, message }
  static const String support = '$baseApi/app/support';

  // ── Auth ──────────────────────────────────────────────────
  static const String signUp    = "/app/signup";
  static const String verifyOtp = "$baseApi/app/otp";
  static const String login     = "/app/login";
  static const String logout    = '$baseApi/app/logout'; // NEW
  static const String updateRole = "/update-role";

  // ── Exhibition Services ← NEW ─────────────────────────────
  /// GET /api/getexhibitionservice           — full list
  static const String exhibitionServices =
      '$baseApi/api/getexhibitionservice';

  /// GET /api/getexhibitionservicebyid/:id   — single detail
  static const String exhibitionServiceById =
      '$baseApi/api/getexhibitionservicebyid';

  // ── Exhibitions ───────────────────────────────────────────
 // static const String exhibitionsEndpoint = "$baseApi/api/admin/exhibition";
  static const String exhibitionsEndpoint = "$baseApi/api/app/allexhibitions";
  static const String exhibitiondetail    = "$baseApi/api/findexhibition";
  static const String filterExhibitions   = "$baseApi/api/filter";

  static const String upcomingEndpoint = "$baseApi/upcoming";

  static const String ongoingEndpoint = "$baseApi/ongoing";

  static const String previousEndpoint = "$baseApi/previous";

  static const String upcomingSearchEndpoint = "/upcomingsearch";
  static const String ongoingSearchEndpoint = "/ongoingsearch";
  static const String previousSearchEndpoint = "/previoussearch";

  /// GET /api/exhibitions/thisweek?page=&limit=
  static const String thisWeekExhibitions = "$baseApi/api/exhibitions/thisweek";

  /// GET /api/exhibitions/monthly?month=&year=&page=&limit=
  static const String monthlyExhibitions = "$baseApi/api/exhibitions/monthly";


  // ── Companies & Products ──────────────────────────────────
  static const String companylist   = "$baseApi/api/company/";
  static const String companydetail = "$baseApi/api/company/addproduct/";
  static const String productlist   = "$baseApi/api/product/";
  static const String productdetail = "$baseApi/api/product/detail/";

  // ── Locations ─────────────────────────────────────────────
  static const String countries = "$baseApi/locations/countries";
  static const String states    = "$baseApi/locations/states/";
  static const String cities    = "$baseApi/locations/cities/";


  // ── Wishlist ← NEW ────────────────────────────────────────
  /// POST   /api/saveexhibitions/:userId  — save exhibition
  /// GET    /api/saveexhibitions/:userId  — fetch wishlist
  static const String saveExhibitions  = '$baseApi/api/saveexhibitions';

  /// DELETE /api/unsave/:userId  — remove from wishlist
  static const String unsaveExhibition = '$baseApi/api/unsave';

  // ── Profile  ← NEW ────────────────────────────────────────
  /// POST  body: x-www-form-urlencoded { name, email, phone? }
  static const String updateProfile   = "$baseApi/api/app/update-profile";

  static const String updateQRProfile   = "$baseApi/app/profile_uppdate";

  /// POST  body: x-www-form-urlencoded { email, newPass }
  static const String forgotPassword  = "$baseApi/api/app/forgot-password";

  /// POST  body: x-www-form-urlencoded { email, otp }
  static const String verifyForgotPass = "$baseApi/api/app/verify-forgot-password";

  /// DELETE  body: { password }  header: Authorization: Bearer <token>
  static const String deleteAccount = "$baseApi/api/account";

  // ── Utility ───────────────────────────────────────────────
  /// Resolves a possibly-relative media path into an absolute URL.
  /// Safe to call on a value that's already an absolute URL — it's
  /// returned unchanged instead of being double-prefixed.
  static String mediaUrl(String path) {
    if (path.isEmpty) return "";
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }
    final cleaned = path.replaceAll(r"\", "/").replaceAll("//", "/");
    final normalized = cleaned.startsWith('/') ? cleaned : '/$cleaned';
    return "$host$normalized";
  }
}
