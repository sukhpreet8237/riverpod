import 'dart:io';

class AddExhibitionModel {
  final String exhibitionName;
  final String exhibitionAddress;
  final String category;
  final String venue;

  final DateTime? startingDate;
  final DateTime? endingDate;

  final String email;

  final File? exhibitionImage;
  final File? layout;
  final File? exhibitionBrochure;


  final String? exhibitionImageUrl;
  final String? layoutUrl;
  final String? brochureUrl;

  final String aboutExhibition;
  final String speakers;
  final String session;
  final String sponsor;

  final String privacyPolicy;
  final String partners;
  final String termsOfService;
  final String support;

  final String visitor;
  final String exhibitorProfile;

  final String country;
  final String state;
  final String city;

  final String aboutOrganiser;
  final String whyExhibit;
  final String whyVisit;

  const AddExhibitionModel({
    this.exhibitionName = "",
    this.exhibitionAddress = "",
    this.category = "",
    this.venue = "",
    this.startingDate,
    this.endingDate,
    this.email = "",
    this.exhibitionImage,
    this.layout,
    this.exhibitionBrochure,
    this.exhibitionImageUrl,
    this.layoutUrl,
    this.brochureUrl,

    this.aboutExhibition = "",
    this.speakers = "",
    this.session = "",
    this.sponsor = "",
    this.privacyPolicy = "",
    this.partners = "",
    this.termsOfService = "",
    this.support = "",
    this.visitor = "",
    this.exhibitorProfile = "",
    this.country = "",
    this.state = "",
    this.city = "",
    this.aboutOrganiser = "",
    this.whyExhibit = "",
    this.whyVisit = "",
  });

  AddExhibitionModel copyWith({
    String? exhibitionName,
    String? exhibitionAddress,
    String? category,
    String? venue,
    DateTime? startingDate,
    DateTime? endingDate,
    String? email,
    File? exhibitionImage,
    File? layout,
    File? exhibitionBrochure,
    String? exhibitionImageUrl,
    String? layoutUrl,
    String? brochureUrl,
    String? aboutExhibition,
    String? speakers,
    String? session,
    String? sponsor,
    String? privacyPolicy,
    String? partners,
    String? termsOfService,
    String? support,
    String? visitor,
    String? exhibitorProfile,
    String? country,
    String? state,
    String? city,
    String? aboutOrganiser,
    String? whyExhibit,
    String? whyVisit,
  }) {
    return AddExhibitionModel(
      exhibitionName: exhibitionName ?? this.exhibitionName,
      exhibitionAddress:
      exhibitionAddress ?? this.exhibitionAddress,
      category: category ?? this.category,
      venue: venue ?? this.venue,
      startingDate: startingDate ?? this.startingDate,
      endingDate: endingDate ?? this.endingDate,
      email: email ?? this.email,
      exhibitionImage:
      exhibitionImage ?? this.exhibitionImage,
      layout: layout ?? this.layout,
      exhibitionBrochure:
      exhibitionBrochure ?? this.exhibitionBrochure,
      exhibitionImageUrl:
      exhibitionImageUrl ?? this.exhibitionImageUrl,

      layoutUrl:
      layoutUrl ?? this.layoutUrl,

      brochureUrl:
      brochureUrl ?? this.brochureUrl,
      aboutExhibition:
      aboutExhibition ?? this.aboutExhibition,
      speakers: speakers ?? this.speakers,
      session: session ?? this.session,
      sponsor: sponsor ?? this.sponsor,
      privacyPolicy:
      privacyPolicy ?? this.privacyPolicy,
      partners: partners ?? this.partners,
      termsOfService:
      termsOfService ?? this.termsOfService,
      support: support ?? this.support,
      visitor: visitor ?? this.visitor,
      exhibitorProfile:
      exhibitorProfile ?? this.exhibitorProfile,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      aboutOrganiser:
      aboutOrganiser ?? this.aboutOrganiser,
      whyExhibit: whyExhibit ?? this.whyExhibit,
      whyVisit: whyVisit ?? this.whyVisit,
    );
  }
}