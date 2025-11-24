import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bbakids/routes/app_routes.dart';
import 'package:bbakids/utils/app_theme.dart';
import 'package:bbakids/controller/auth_controller.dart';
import 'package:bbakids/controller/home_controller.dart';
import 'package:bbakids/controller/feed_controller.dart';
import 'package:bbakids/controller/subscription_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());
    Get.put(HomeController());
    Get.put(FeedController());
    Get.put(SubscriptionController());
    
    return GetMaterialApp(
      title: 'BBaKids',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}