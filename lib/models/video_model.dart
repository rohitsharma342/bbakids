class VideoModel {
  final String id;
  final String title;
  final String thumbnail;
  final String videoUrl;
  final String duration;
  final String category;
  final bool isLiked;
  final bool isDisliked;
  final int views;
  final String ageGroup;

  VideoModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.videoUrl,
    required this.duration,
    required this.category,
    this.isLiked = false,
    this.isDisliked = false,
    this.views = 0,
    required this.ageGroup,
  });

  VideoModel copyWith({
    String? id,
    String? title,
    String? thumbnail,
    String? videoUrl,
    String? duration,
    String? category,
    bool? isLiked,
    bool? isDisliked,
    int? views,
    String? ageGroup,
  }) {
    return VideoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      thumbnail: thumbnail ?? this.thumbnail,
      videoUrl: videoUrl ?? this.videoUrl,
      duration: duration ?? this.duration,
      category: category ?? this.category,
      isLiked: isLiked ?? this.isLiked,
      isDisliked: isDisliked ?? this.isDisliked,
      views: views ?? this.views,
      ageGroup: ageGroup ?? this.ageGroup,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnail': thumbnail,
      'videoUrl': videoUrl,
      'duration': duration,
      'category': category,
      'isLiked': isLiked,
      'isDisliked': isDisliked,
      'views': views,
      'ageGroup': ageGroup,
    };
  }

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      videoUrl: json['videoUrl'],
      duration: json['duration'],
      category: json['category'],
      isLiked: json['isLiked'] ?? false,
      isDisliked: json['isDisliked'] ?? false,
      views: json['views'] ?? 0,
      ageGroup: json['ageGroup'],
    );
  }
}