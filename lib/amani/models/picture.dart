class Picture {
  final int id;
  final String title;
  final String description;
  final String imageUrl;

  Picture({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  factory Picture.fromJson(Map<String, dynamic> json) {
    return Picture(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
    );
  }
}