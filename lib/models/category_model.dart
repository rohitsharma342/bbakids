class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final String color;
  final int videoCount;
  final bool isPopular;
  final String description;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.videoCount,
    this.isPopular = false,
    required this.description,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      icon: json['icon'] ?? 'play_circle',
      color: json['color'] ?? '#FF6B6B',
      videoCount: json['video_count'] ?? 0,
      isPopular: json['is_popular'] ?? false,
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'video_count': videoCount,
      'is_popular': isPopular,
      'description': description,
    };
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    String? icon,
    String? color,
    int? videoCount,
    bool? isPopular,
    String? description,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      videoCount: videoCount ?? this.videoCount,
      isPopular: isPopular ?? this.isPopular,
      description: description ?? this.description,
    );
  }

  @override
  String toString() {
    return 'CategoryModel(id: $id, name: $name, videoCount: $videoCount, isPopular: $isPopular)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CategoryModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}