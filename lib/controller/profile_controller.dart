import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bbakids/models/child_profile.dart';
import 'package:bbakids/controller/auth_controller.dart';
import 'package:bbakids/routes/app_routes.dart';

class ProfileController extends GetxController {
  var isLoading = false.obs;
  var userName = 'Parent Name'.obs;
  var userEmail = 'parent@example.com'.obs;
  var userPhone = '+1234567890'.obs;
  var childProfiles = <Map<String, dynamic>>[].obs;
  var hasActiveSubscription = false.obs;
  var subscriptionPlan = 'No Active Plan'.obs;
  var subscriptionExpiry = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
    loadChildProfiles();
    loadSubscriptionStatus();
  }

  void loadUserProfile() {
    isLoading.value = true;
    
    // Load from SharedPreferences or API
    Future.delayed(Duration(milliseconds: 500), () async {
      final prefs = await SharedPreferences.getInstance();
      
      // Get phone from auth
      final phone = prefs.getString('phone_number') ?? '+1234567890';
      userPhone.value = phone;
      
      // Simulate loading other user data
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

  void loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    hasActiveSubscription.value = prefs.getBool('has_active_subscription') ?? false;
    
    if (hasActiveSubscription.value) {
      subscriptionPlan.value = 'Premium Monthly';
      final expiryString = prefs.getString('subscription_expiry');
      if (expiryString != null) {
        final expiry = DateTime.parse(expiryString);
        subscriptionExpiry.value = '${expiry.day}/${expiry.month}/${expiry.year}';
      }
    } else {
      subscriptionPlan.value = 'No Active Plan';
      subscriptionExpiry.value = '';
    }
  }

  void editParentProfile() {
    Get.dialog(
      AlertDialog(
        title: Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: TextEditingController(text: userName.value),
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => userName.value = value,
            ),
            SizedBox(height: 16),
            TextField(
              controller: TextEditingController(text: userEmail.value),
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => userEmail.value = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              updateUserProfile(userName.value, userEmail.value);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  void navigateToPaywall() {
    Get.toNamed(AppRoutes.paywall);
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
              // Use AuthController for logout
              final authController = Get.find<AuthController>();
              authController.logout();
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}