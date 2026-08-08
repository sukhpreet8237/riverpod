// ============================================================
//  wishlist_model.dart
//  Path: lib/features/wishlist/model/wishlist_model.dart
//
//  Represents one wishlist document from the server.
//  Each document has a list of saved exhibitions inside it.
// ============================================================

class WishlistExhibition {
  final String id;
  final String exhibitionName;
  final String? exhibitionUrl;
  final String? startingDate;
  final String? endingDate;
  final String? city;
  final String? state;
  final String? country;
  final String? venue;
  final String? category;
  final String? aboutExhibition;
  final String? aboutOrganiser;
  final String? email;

  const WishlistExhibition({
    required this.id,
    required this.exhibitionName,
    this.exhibitionUrl,
    this.startingDate,
    this.endingDate,
    this.city,
    this.state,
    this.country,
    this.venue,
    this.category,
    this.aboutExhibition, this.aboutOrganiser,
    this.email,
  });

  factory WishlistExhibition.fromJson(Map<String, dynamic> json) =>
      WishlistExhibition(
        id:               json['_id']               ?? '',
        exhibitionName:   json['exhibition_name']    ?? '',
        exhibitionUrl:    json['exhibtion_url'],
        startingDate:     json['starting_date'],
        endingDate:       json['ending_date'],
        city:             json['city'],
        state:            json['state'],
        country:          json['country'],
        venue:            json['venue'],
        category:         json['category'],
        aboutExhibition:  json['about_exhibition'],
        aboutOrganiser:   json['about_organiser'],
        email:            json['email'],
      );
}

class WishlistItem {
  final String wishlistDocId;   // _id of the saved-exhibitions document (used for unsave)
  final WishlistExhibition exhibition;

  const WishlistItem({
    required this.wishlistDocId,
    required this.exhibition,
  });
}