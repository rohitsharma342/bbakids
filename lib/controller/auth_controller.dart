import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bbakids/services/api_service.dart';
import 'package:bbakids/models/child_profile.dart';
import 'package:bbakids/routes/app_routes.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var phoneNumber = ''.obs;
  var isOTPSent = false.obs;
  var resendCountdown = 0.obs;
  var errorMessage = ''.obs;
  var childProfile = Rxn<ChildProfile>();
  var isLoggedIn = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }
  
  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final phone = prefs.getString('phone_number');
    final profileJson = prefs.getString('child_profile');
    final hasSubscription = prefs.getBool('has_active_subscription') ?? false;
    
    if (phone != null && profileJson != null && hasSubscription) {
      phoneNumber.value = phone;
      isLoggedIn.value = true;
      // Navigate to home if already logged in
      Get.offAllNamed(AppRoutes.home);
    }
  }
  
  Future<void> sendOTP(String phone) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final success = await ApiService.sendOTP(phone);
      if (success) {
        phoneNumber.value = phone;
        isOTPSent.value = true;
        startResendCountdown();
      } else {
        errorMessage.value = 'Failed to send OTP. Please try again.';
      }
    } catch (e) {
      errorMessage.value = 'Network error. Please check your connection.';
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> verifyOTP(String otp) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final success = await ApiService.verifyOTP(phoneNumber.value, otp);
      if (success) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('phone_number', phoneNumber.value);
        Get.offNamed(AppRoutes.createProfile);
      } else {
        errorMessage.value = 'Invalid OTP. Please try again.';
      }
    } catch (e) {
      errorMessage.value = 'Verification failed. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> createProfile(String name, String ageGroup) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final success = await ApiService.createChildProfile(name, ageGroup);
      if (success) {
        final profile = ChildProfile(
          name: name,
          ageGroup: ageGroup,
          createdAt: DateTime.now(),
        );
        
        childProfile.value = profile;
        
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('child_profile', profile.toJson().toString());
        
        Get.offNamed(AppRoutes.paywall);
      } else {
        errorMessage.value = 'Failed to create profile. Please try again.';
      }
    } catch (e) {
      errorMessage.value = 'Network error. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
  
  void startResendCountdown() {
    resendCountdown.value = 30;
    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 1));
      if (resendCountdown.value > 0) {
        resendCountdown.value--;
        return true;
      }
      return false;
    });
  }
  
  void clearError() {
    errorMessage.value = '';
  }
  
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    phoneNumber.value = '';
    isOTPSent.value = false;
    childProfile.value = null;
    isLoggedIn.value = false;
    errorMessage.value = '';
    
    Get.offAllNamed(AppRoutes.phoneSignup);
  }
}