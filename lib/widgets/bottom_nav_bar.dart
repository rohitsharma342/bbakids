import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bbakids/controller/home_controller.dart';
import 'package:bbakids/routes/app_routes.dart';
import 'package:bbakids/utils/app_theme.dart';

class BottomNavBar extends StatelessWidget {
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => BottomNavigationBar(
          currentIndex: homeController.currentTabIndex.value,
          onTap: _onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.subtextColor,
          elevation: 8,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.video_library_outlined),
              activeIcon: Icon(Icons.video_library),
              label: 'Feed',
            ),
          ],
        ));
  }

  void _onTap(int index) {
    homeController.changeTab(index);
    
    switch (index) {
      case 0:
        if (Get.currentRoute != AppRoutes.home) {
          Get.offNamed(AppRoutes.home);
        }
        break;
      case 1:
        if (Get.currentRoute != AppRoutes.feed) {
          Get.offNamed(AppRoutes.feed);
        }
        break;
    }
  }
}