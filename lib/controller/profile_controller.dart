import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bbakids/models/child_profile.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs;
  var userName = 'Parent Name'.obs;
  var userEmail = 'parent@example.com'.obs;
  var childProfiles = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
    loadChildProfiles();
  }

  void loadUserProfile() {
    isLoading.value = true;
    
    // Simulate API call
    Future.delayed(Duration(milliseconds: 500), () {
      userName.value = 'Sarah Johnson';
      userEmail.value = 'sarah.johnson@email.com';
      isLoading.value = false;
    });
  }

  void loadChildProfiles() {
    // Simulate loading child profiles
    childProfiles.value = [
      {
        'id': '1',
        'name': 'Emma',
        'age': 5,
        'avatar': '',
      },
      {
        'id': '2',
        'name': 'Lucas',
        'age': 3,
        'avatar': '',
      },
    ];
  }

  void navigateToSettings() {
    Get.snackbar(
      'Settings',
      'Settings screen coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToNotifications() {
    Get.snackbar(
      'Notifications',
      'Notification settings coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToSupport() {
    Get.snackbar(
      'Help & Support',
      'Support center coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToPrivacy() {
    Get.snackbar(
      'Privacy Policy',
      'Privacy policy coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void addChildProfile() {
    Get.snackbar(
      'Add Child',
      'Add child profile feature coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void editChildProfile(Map<String, dynamic> child) {
    Get.snackbar(
      'Edit Profile',
      'Edit ${child['name']}\'s profile',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void updateUserProfile(String name, String email) {
    userName.value = name;
    userEmail.value = email;
    
    Get.snackbar(
      'Profile Updated',
      'Your profile has been updated successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              // Perform logout logic here
              Get.offAllNamed('/phone-signup');
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}