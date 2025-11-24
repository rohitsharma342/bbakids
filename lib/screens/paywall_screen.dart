import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:bbakids/controller/subscription_controller.dart';
import 'package:bbakids/models/subscription_model.dart';
import 'package:bbakids/utils/app_theme.dart';

class PaywallScreen extends StatelessWidget {
  final SubscriptionController subscriptionController =
      Get.find<SubscriptionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose Your Plan'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 20),
            Icon(
              Icons.star,
              size: 80,
              color: AppTheme.primaryColor,
            ),
            SizedBox(height: 20),
            Text(
              'Unlock Premium Content',
              style: Theme.of(context).textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              'Access unlimited videos, educational content, and more!',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            Expanded(
              child: Obx(() => ListView.builder(
                    itemCount: subscriptionController.subscriptionPlans.length,
                    itemBuilder: (context, index) {
                      final plan = subscriptionController.subscriptionPlans[index];
                      return _buildPlanCard(plan);
                    },
                  )),
            ),
            Obx(() {
              if (subscriptionController.errorMessage.value.isNotEmpty) {
                return Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: AppTheme.errorColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    subscriptionController.errorMessage.value,
                    style: TextStyle(color: AppTheme.errorColor),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return SizedBox.shrink();
            }),
            Obx(() => ElevatedButton(
                  onPressed: subscriptionController.isLoading.value
                      ? null
                      : () => subscriptionController.subscribe(),
                  child: subscriptionController.isLoading.value
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          'Subscribe Now',
                          style: TextStyle(fontSize: 16),
                        ),
                )),
            SizedBox(height: 16),
            GestureDetector(
              onTap: () => _showTermsAndConditions(),
              child: Text(
                'By subscribing, you agree to our Terms and Conditions',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.subtextColor,
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(SubscriptionModel plan) {
    return Obx(() => GestureDetector(
          onTap: () {
            subscriptionController.selectPlan(plan);
            subscriptionController.clearError();
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: subscriptionController.selectedPlan.value?.planId ==
                        plan.planId
                    ? AppTheme.primaryColor
                    : AppTheme.disabledColor,
                width: subscriptionController.selectedPlan.value?.planId ==
                        plan.planId
                    ? 2
                    : 1,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  plan.title,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textColor,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  plan.description,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.subtextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                plan.price,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              Text(
                                plan.duration,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.subtextColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (plan.isPopular)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16),
                          bottomLeft: Radius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Popular',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                if (subscriptionController.selectedPlan.value?.planId ==
                    plan.planId)
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Icon(
                      Icons.check_circle,
                      color: AppTheme.primaryColor,
                      size: 24,
                    ),
                  ),
              ],
            ),
          ),
        ));
  }

  void _showTermsAndConditions() {
    Get.dialog(
      AlertDialog(
        title: Text('Terms and Conditions'),
        content: SingleChildScrollView(
          child: Text(
            'By using BBaKids, you agree to our terms of service. '
            'Your subscription will automatically renew unless cancelled. '
            'All content is protected by copyright and is intended for '
            'personal use only. We are committed to providing safe, '
            'age-appropriate content for children.',
            style: TextStyle(fontSize: 14),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}