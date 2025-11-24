import 'package:get/get.dart';
import 'package:bbakids/screens/splash_screen.dart';
import 'package:bbakids/screens/phone_signup_screen.dart';
import 'package:bbakids/screens/create_profile_screen.dart';
import 'package:bbakids/screens/paywall_screen.dart';
import 'package:bbakids/screens/home_screen.dart';
import 'package:bbakids/screens/feed_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String phoneSignup = '/phone-signup';
  static const String createProfile = '/create-profile';
  static const String paywall = '/paywall';
  static const String home = '/home';
  static const String feed = '/feed';

  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => SplashScreen(),
    ),
    GetPage(
      name: phoneSignup,
      page: () => PhoneSignupScreen(),
    ),
    GetPage(
      name: createProfile,
      page: () => CreateProfileScreen(),
    ),
    GetPage(
      name: paywall,
      page: () => PaywallScreen(),
    ),
    GetPage(
      name: home,
      page: () => HomeScreen(),
    ),
    GetPage(
      name: feed,
      page: () => FeedScreen(),
    ),
  ];
}