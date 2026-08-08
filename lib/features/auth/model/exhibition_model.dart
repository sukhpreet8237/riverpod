class Exhibition {
  final String? id;
  final String? exhibitionName;
  final String? addedBy;
  final String? exhibitionAddress;
  final String? category;
  final String? venue;

  final DateTime startingDate;
  final DateTime endingDate;

  final String? email;
  final String? createdBy;

  final String? aboutExhibition;
  final String? aboutOrganiser;

  final String? exhibitionUrl;
  final String? layoutUrl;
  final String? layoutPreviewUrl;
  final String? originalImageUrl;
  final String? thumbnailUrl;
  final String? exhibitionBrochureUrl;

  final String? speakers;
  final String? session;
  final String? sponsor;
  final String? privacyPolicy;
  final String? partners;
  final String? termsOfService;
  final String? support;

  final String? visitor;
  final String? exhibitorProfile;

  final String? country;
  final String? state;
  final String? city;

  final String? whyExhibit;
  final String? whyVisit;

  final DateTime createdAt;
  final DateTime updatedAt;

  final int v;

  Exhibition({
    required this.id,
    required this.exhibitionName,
    required this.addedBy,
    required this.exhibitionAddress,
    required this.category,
    required this.venue,
    required this.startingDate,
    required this.endingDate,
    required this.email,
    required this.createdBy,
    required this.aboutExhibition,
    required this.aboutOrganiser,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.exhibitionUrl,
    this.layoutUrl,
    this.layoutPreviewUrl,
    this.originalImageUrl,
    this.thumbnailUrl,
    this.exhibitionBrochureUrl,
    this.speakers,
    this.session,
    this.sponsor,
    this.privacyPolicy,
    this.partners,
    this.termsOfService,
    this.support,
    this.visitor,
    this.exhibitorProfile,
    this.country,
    this.state,
    this.city,
    this.whyExhibit,
    this.whyVisit,
  });

  factory Exhibition.fromJson(Map<String, dynamic> json) {
    return Exhibition(
      id: json['_id'] ?? '',
      exhibitionName: json['exhibition_name'] ?? '',
      addedBy: json['addedBy'] ?? '',
      exhibitionAddress: json['exhibition_address'] ?? '',
      category: json['category'] ?? '',
      venue: json['venue'] ?? '',

      startingDate: json["starting_date"] != null
          ? DateTime.parse(json["starting_date"])
          : DateTime.now(),

      endingDate: json["ending_date"] != null
          ? DateTime.parse(json["ending_date"])
          : DateTime.now(),

      email: json['email'] ?? '',
      createdBy: json['createdby'] ?? '',

      aboutExhibition: json['about_exhibition'] ?? '',
      aboutOrganiser: json['about_organiser'] ?? '',

      exhibitionUrl: json['exhibtion_url'],
      layoutUrl: json['layout_url'],
      layoutPreviewUrl: json['layout_preview_url'],
      originalImageUrl: json['original_image_url'],
      thumbnailUrl: json['thumbnail_url'],
      exhibitionBrochureUrl: json['exhibition_brochure_url'],

      speakers: json['speakers'],
      session: json['session'],
      sponsor: json['sponsor'],
      privacyPolicy: json['privacy_policy'],
      partners: json['partners'],
      termsOfService: json['terms_of_service'],
      support: json['Support'],

      // API key is "vistor"
      visitor: json['vistor'],
      exhibitorProfile: json['exhibitor_profile'],

      country: json['country'],
      state: json['state'],
      city: json['city'],

      whyExhibit: json['why_Exhibit'],
      whyVisit: json['why_visit'],

      createdAt: json["createdAt"] != null
          ? DateTime.parse(json["createdAt"])
          : DateTime.now(),

      updatedAt: json["updatedAt"] != null
          ? DateTime.parse(json["updatedAt"])
          : DateTime.now(),

      // createdAt: DateTime.parse(json['createdAt']),
      // updatedAt: DateTime.parse(json['updatedAt']),

      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'exhibition_name': exhibitionName,
      'addedBy': addedBy,
      'exhibition_address': exhibitionAddress,
      'category': category,
      'venue': venue,
      'starting_date': startingDate.toIso8601String(),
      'ending_date': endingDate.toIso8601String(),
      'email': email,
      'createdby': createdBy,
      'about_exhibition': aboutExhibition,
      'about_organiser': aboutOrganiser,
      'exhibtion_url': exhibitionUrl,
      'layout_url': layoutUrl,
      'layout_preview_url': layoutPreviewUrl,
      'original_image_url': originalImageUrl,
      'thumbnail_url': thumbnailUrl,
      'exhibition_brochure_url': exhibitionBrochureUrl,
      'speakers': speakers,
      'session': session,
      'sponsor': sponsor,
      'privacy_policy': privacyPolicy,
      'partners': partners,
      'terms_of_service': termsOfService,
      'Support': support,
      'vistor': visitor,
      'exhibitor_profile': exhibitorProfile,
      'country': country,
      'state': state,
      'city': city,
      'why_Exhibit': whyExhibit,
      'why_visit': whyVisit,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
    };
  }
}


// class Exhibition {
//   final String id;
//   final String exhibitionName;
//   final String addedBy;
//   final String exhibitionAddress;
//   final String category;
//   final String venue;
//   final DateTime startingDate;
//   final DateTime endingDate;
//   final String createdBy;
//   final String aboutExhibition;
//   final String aboutOrganiser;
//
//   final String? exhibitionUrl;
//   final String? layoutUrl;
//
//   final String? speakers;
//   final String? session;
//   final String? sponsor;
//   final String? privacyPolicy;
//   final String? partners;
//   final String? termsOfService;
//   final String? support;
//   final String? email;
//
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final int v;
//
//   Exhibition({
//     required this.id,
//     required this.exhibitionName,
//     required this.addedBy,
//     required this.exhibitionAddress,
//     required this.category,
//     required this.venue,
//     required this.startingDate,
//     required this.endingDate,
//     required this.createdBy,
//     required this.aboutExhibition,
//     required this.aboutOrganiser,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.v,
//     this.exhibitionUrl,
//     this.layoutUrl,
//     this.speakers,
//     this.session,
//     this.sponsor,
//     this.privacyPolicy,
//     this.partners,
//     this.termsOfService,
//     this.support,
//     this.email,
//   });
//
//   /// ✅ THIS IS WHAT YOU WERE MISSING
//   factory Exhibition.fromJson(Map<String, dynamic> json) {
//     return Exhibition(
//       id: json['_id'] ?? '',
//       exhibitionName: json['exhibition_name'] ?? '',
//       addedBy: json['addedBy'] ?? '',
//       exhibitionAddress: json['exhibition_address'] ?? '',
//       category: json['category'] ?? '',
//       venue: json['venue'] ?? '',
//       startingDate: DateTime.parse(json['starting_date']),
//       endingDate: DateTime.parse(json['ending_date']),
//       createdBy: json['createdby'] ?? '',
//       aboutExhibition: json['about_exhibition'] ?? '',
//       aboutOrganiser: json['about_organiser'] ?? '',
//       exhibitionUrl: json['exhibtion_url'],
//       layoutUrl: json['layout_url'],
//       speakers: json['speakers'],
//       session: json['session'],
//       sponsor: json['sponsor'],
//       privacyPolicy: json['privacy_policy'],
//       partners: json['partners'],
//       termsOfService: json['terms_of_service'],
//       support: json['Support'],
//       email: json['email'],
//       createdAt: DateTime.parse(json['createdAt']),
//       updatedAt: DateTime.parse(json['updatedAt']),
//       v: json['__v'] ?? 0,
//       );
//   }
// }
