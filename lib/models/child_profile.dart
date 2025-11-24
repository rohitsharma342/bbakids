class ChildProfile {
  final String name;
  final String ageGroup;
  final DateTime createdAt;

  ChildProfile({
    required this.name,
    required this.ageGroup,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'ageGroup': ageGroup,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ChildProfile.fromJson(Map<String, dynamic> json) {
    return ChildProfile(
      name: json['name'],
      ageGroup: json['ageGroup'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}