class SubscriptionModel {
  final String planId;
  final String title;
  final String price;
  final String duration;
  final String description;
  final bool isPopular;
  final DateTime? expiresAt;
  final bool isActive;

  SubscriptionModel({
    required this.planId,
    required this.title,
    required this.price,
    required this.duration,
    required this.description,
    this.isPopular = false,
    this.expiresAt,
    this.isActive = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'planId': planId,
      'title': title,
      'price': price,
      'duration': duration,
      'description': description,
      'isPopular': isPopular,
      'expiresAt': expiresAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      planId: json['planId'],
      title: json['title'],
      price: json['price'],
      duration: json['duration'],
      description: json['description'],
      isPopular: json['isPopular'] ?? false,
      expiresAt: json['expiresAt'] != null 
          ? DateTime.parse(json['expiresAt']) 
          : null,
      isActive: json['isActive'] ?? false,
    );
  }
}