import 'package:flutter/material.dart';

class KidThemeColors {
  // Primary Colors - Bright and Cheerful
  static const Color primaryBright = Color(0xFFFF6B6B);
  static const Color primaryDark = Color(0xFFE55555);
  static const Color primaryLight = Color(0xFFFF9999);
  
  // Accent Colors - Fun and Playful
  static const Color accentBlue = Color(0xFF4ECDC4);
  static const Color accentYellow = Color(0xFFFFE66D);
  static const Color accentPink = Color(0xFFFF8A95);
  static const Color accentGreen = Color(0xFF95E1D3);
  static const Color accentPurple = Color(0xFFB8A9FF);
  static const Color accentOrange = Color(0xFFFFB347);
  
  // Background Colors - Soft and Gentle
  static const Color backgroundGradientStart = Color(0xFFFFF8F3);
  static const Color backgroundGradientEnd = Color(0xFFF0F8FF);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundCard = Color(0xFFFFFFFF);
  
  // Text Colors - Clear and Readable
  static const Color textPrimary = Color(0xFF2D3748);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textLight = Color(0xFFA0AEC0);
  static const Color textOnDark = Color(0xFFFFFFFF);
  
  // Border and Divider Colors
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderMedium = Color(0xFFCBD5E0);
  static const Color divider = Color(0xFFF7FAFC);
  
  // Status Colors - Kid-Friendly
  static const Color success = Color(0xFF68D391);
  static const Color warning = Color(0xFFFBD38D);
  static const Color error = Color(0xFFFC8181);
  static const Color info = Color(0xFF63B3ED);
  
  // Interactive Colors
  static const Color buttonPrimary = primaryBright;
  static const Color buttonSecondary = accentBlue;
  static const Color buttonDisabled = Color(0xFFE2E8F0);
  
  // Shadow Colors
  static const Color shadowLight = Color(0x0D000000);
  static const Color shadowMedium = Color(0x1A000000);
  static const Color shadowDark = Color(0x26000000);
  
  // Gradient Combinations
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBright, accentPink],
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundGradientStart, backgroundGradientEnd],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [backgroundCard, backgroundLight],
  );
  
  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentBlue, Color(0xFF36B5AA)],
  );
  
  static const LinearGradient yellowGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentYellow, Color(0xFFFFD93D)],
  );
  
  static const LinearGradient greenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentGreen, Color(0xFF7DDCC9)],
  );
  
  static const LinearGradient purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentPurple, Color(0xFFA094E6)],
  );
  
  // Category-specific colors
  static const Map<String, Color> categoryColors = {
    'Educational': accentBlue,
    'Entertainment': accentPink,
    'Music': accentYellow,
    'Stories': accentGreen,
    'Games': accentPurple,
    'Popular': primaryBright,
    'Recent': accentOrange,
    'Favorites': error,
  };
  
  // Age-appropriate color schemes
  static const Map<String, List<Color>> ageGroupColors = {
    'toddler': [accentYellow, accentGreen, accentBlue],
    'preschool': [primaryBright, accentPink, accentPurple],
    'school': [accentBlue, accentGreen, primaryBright],
    'teen': [primaryDark, accentPurple, accentBlue],
  };
  
  // Helper methods
  static Color getCategoryColor(String category) {
    return categoryColors[category] ?? primaryBright;
  }
  
  static List<Color> getAgeGroupColors(String ageGroup) {
    return ageGroupColors[ageGroup] ?? [primaryBright, accentBlue, accentGreen];
  }
  
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  static LinearGradient createGradient(Color start, Color end) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [start, end],
    );
  }
}