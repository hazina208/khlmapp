class Video {
  final int id;
  final String title;
  final String description;
  final String videoUrl;

  Video({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      videoUrl: json['video_url'] ?? '',
    );
  }
}