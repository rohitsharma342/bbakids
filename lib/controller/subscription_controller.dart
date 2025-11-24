import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bbakids/services/api_service.dart';
import 'package:bbakids/models/subscription_model.dart';
import 'package:bbakids/utils/constants.dart';
import 'package:bbakids/routes/app_routes.dart';

class SubscriptionController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedPlan = Rxn<SubscriptionModel>();
  var subscriptionPlans = <SubscriptionModel>[].obs;
  var hasActiveSubscription = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadSubscriptionPlans();
    checkActiveSubscription();
  }
  
  void loadSubscriptionPlans() {
    subscriptionPlans.value = Constants.subscriptionPlans.map((plan) => 
      SubscriptionModel.fromJson(plan)
    ).toList();
  }
  
  Future<void> checkActiveSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    hasActiveSubscription.value = prefs.getBool('has_active_subscription') ?? false;
  }
  
  void selectPlan(SubscriptionModel plan) {
    selectedPlan.value = plan;
  }
  
  Future<void> subscribe() async {
    if (selectedPlan.value == null) {
      errorMessage.value = 'Please select a subscription plan';
      return;
    }
    
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final success = await ApiService.processPayment(selectedPlan.value!.planId);
      
      if (success) {
        // Save subscription status
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('has_active_subscription', true);
        
        // Calculate expiry date
        DateTime expiryDate;
        if (selectedPlan.value!.planId == 'daily') {
          expiryDate = DateTime.now().add(Duration(days: 1));
        } else {
          expiryDate = DateTime.now().add(Duration(days: 30));
        }
        
        await prefs.setString('subscription_expiry', expiryDate.toIso8601String());
        
        hasActiveSubscription.value = true;
        
        Get.snackbar(
          'Success!', 
          'Subscription activated successfully',
          snackPosition: SnackPosition.TOP,
        );
        
        Get.offAllNamed(AppRoutes.home);
      } else {
        errorMessage.value = 'Payment failed. Please try again.';
      }
    } catch (e) {
      errorMessage.value = 'Payment processing error. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }
  
  void clearError() {
    errorMessage.value = '';
  }
}