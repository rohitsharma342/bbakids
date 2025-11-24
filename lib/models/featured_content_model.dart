class FeaturedContentModel {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String actionText;
  final String backgroundColor;
  final String? videoId;
  final String? categoryId;
  final DateTime? createdAt;
  final DateTime? expiresAt;
  final bool isActive;
  final int priority;

  FeaturedContentModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.actionText,
    required this.backgroundColor,
    this.videoId,
    this.categoryId,
    this.createdAt,
    this.expiresAt,
    this.isActive = true,
    this.priority = 0,
  });

  factory FeaturedContentModel.fromJson(Map<String, dynamic> json) {
    return FeaturedContentModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      imageUrl: json['image_url'] ?? '',
      actionText: json['action_text'] ?? 'Learn More',
      backgroundColor: json['background_color'] ?? '#FF6B6B',
      videoId: json['video_id'],
      categoryId: json['category_id'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'])
          : null,
      isActive: json['is_active'] ?? true,
      priority: json['priority'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'image_url': imageUrl,
      'action_text': actionText,
      'background_color': backgroundColor,
      'video_id': videoId,
      'category_id': categoryId,
      'created_at': createdAt?.toIso8601String(),
      'expires_at': expiresAt?.toIso8601String(),
      'is_active': isActive,
      'priority': priority,
    };
  }

  FeaturedContentModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? imageUrl,
    String? actionText,
    String? backgroundColor,
    String? videoId,
    String? categoryId,
    DateTime? createdAt,
    DateTime? expiresAt,
    bool? isActive,
    int? priority,
  }) {
    return FeaturedContentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      imageUrl: imageUrl ?? this.imageUrl,
      actionText: actionText ?? this.actionText,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      videoId: videoId ?? this.videoId,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isActive: isActive ?? this.isActive,
      priority: priority ?? this.priority,
    );
  }

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  bool get isValid {
    return isActive && !isExpired;
  }

  @override
  String toString() {
    return 'FeaturedContentModel(id: $id, title: $title, isActive: $isActive, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FeaturedContentModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}