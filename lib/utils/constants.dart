class Constants {
  static const String appName = 'BBaKids';
  static const String tagline = 'Made With BrainBox';
  static const String baseUrl = 'https://api.bbakids.com';
  
  // Age groups
  static const List<Map<String, dynamic>> ageGroups = [
    {
      'label': '0-2 years',
      'icon': '👶',
      'value': '0-2',
    },
    {
      'label': '2-4 years',
      'icon': '🧒',
      'value': '2-4',
    },
    {
      'label': '4-8 years',
      'icon': '👦',
      'value': '4-8',
    },
    {
      'label': 'Above 8 years',
      'icon': '👧',
      'value': '8+',
    },
  ];
  
  // Subscription plans
  static const List<Map<String, dynamic>> subscriptionPlans = [
    {
      'id': 'daily',
      'title': '24 Hours Access',
      'price': '₹3',
      'duration': '1 day',
      'description': 'Perfect for trying out our content',
    },
    {
      'id': 'monthly',
      'title': 'Monthly Access',
      'price': '₹99',
      'duration': '30 days',
      'description': 'Full access to all premium content',
      'popular': true,
    },
  ];
  
  // Video categories
  static const List<String> videoCategories = [
    'Popular',
    'Educational',
    'Stories',
    'Rhymes',
    'Games',
    'Cartoons',
    'Learning',
    'Fun',
  ];
}