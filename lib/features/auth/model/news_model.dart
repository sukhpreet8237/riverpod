class News{
  final String id;
  final String title;
  final String description;
  final String image;
  final String category;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.category,
});

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['_id'] ?? "",
      title: json['news_title'] ?? '',
      description: json['news_description'] ?? '',
      image: json['news_image_url'] ?? '',
      category: json['new_category'] ?? '',
    );
  }
}