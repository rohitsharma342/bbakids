import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:bbakids/controller/subscription_controller.dart';
import 'package:bbakids/models/subscription_model.dart';
import 'package:bbakids/utils/app_theme.dart';
import 'package:bbakids/widgets/paywall_feature_card.dart';
import 'package:bbakids/widgets/pricing_plan_card.dart';
import 'package:bbakids/widgets/animated_gradient_button.dart';
import 'package:bbakids/widgets/testimonial_card.dart';

class PaywallScreen extends StatefulWidget {
  @override
  _PaywallScreenState createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen>
    with TickerProviderStateMixin {
  final SubscriptionController subscriptionController =
      Get.find<SubscriptionController>();
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
    
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: CustomScrollView(
              slivers: [
                _buildAppBar(),
                _buildHeroSection(),
                _buildFeaturesSection(),
                _buildTestimonialsSection(),
                _buildPricingSection(),
                _buildFooterSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      floating: true,
      leading: IconButton(
        icon: Icon(Icons.close, color: AppTheme.textColor),
        onPressed: () => Get.back(),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text(
            'Skip',
            style: TextStyle(
              color: AppTheme.subtextColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSection() {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.3),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Icon(
                Icons.star_rounded,
                size: 60,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 32),
            Text(
              'Unlock Premium\nContent',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppTheme.textColor,
                height: 1.2,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              'Give your child access to unlimited educational videos,\ninteractive content, and ad-free experience',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.subtextColor,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesSection() {
    final features = [
      {
        'icon': Icons.play_circle_filled_rounded,
        'title': 'Unlimited Videos',
        'description': 'Access to our entire library of educational content',
      },
      {
        'icon': Icons.block_rounded,
        'title': 'Ad-Free Experience',
        'description': 'Uninterrupted learning without any advertisements',
      },
      {
        'icon': Icons.download_rounded,
        'title': 'Offline Viewing',
        'description': 'Download videos to watch anywhere, anytime',
      },
      {
        'icon': Icons.family_restroom_rounded,
        'title': 'Family Profiles',
        'description': 'Create personalized profiles for each child',
      },
    ];

    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            Text(
              'What You Get',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppTheme.textColor,
              ),
            ),
            SizedBox(height: 24),
            ...features.asMap().entries.map((entry) {
              return PaywallFeatureCard(
                icon: entry.value['icon'] as IconData,
                title: entry.value['title'] as String,
                description: entry.value['description'] as String,
                delay: entry.key * 100,
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTestimonialsSection() {
    final testimonials = [
      {
        'name': 'Sarah M.',
        'text': 'My kids love the educational content. It\'s both fun and learning!',
        'rating': 5,
      },
      {
        'name': 'Mike D.',
        'text': 'Finally, a safe platform where I can let my children explore freely.',
        'rating': 5,
      },
      {
        'name': 'Lisa K.',
        'text': 'The offline feature is perfect for long car rides. Highly recommended!',
        'rating': 5,
      },
    ];

    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Loved by Parents',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textColor,
                ),
              ),
            ),
            SizedBox(height: 24),
            Container(
              height: 140,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: testimonials.length,
                itemBuilder: (context, index) {
                  return TestimonialCard(
                    name: testimonials[index]['name'] as String,
                    text: testimonials[index]['text'] as String,
                    rating: testimonials[index]['rating'] as int,
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                testimonials.length,
                (index) => Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? AppTheme.primaryColor
                        : AppTheme.disabledColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPricingSection() {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            Text(
              'Choose Your Plan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppTheme.textColor,
              ),
            ),
            SizedBox(height: 24),
            Obx(() => Column(
              children: subscriptionController.subscriptionPlans
                  .asMap()
                  .entries
                  .map((entry) {
                return PricingPlanCard(
                  plan: entry.value,
                  isSelected: subscriptionController.selectedPlan.value?.planId ==
                      entry.value.planId,
                  onTap: () {
                    subscriptionController.selectPlan(entry.value);
                    subscriptionController.clearError();
                  },
                  delay: entry.key * 100,
                );
              }).toList(),
            )),
            SizedBox(height: 32),
            Obx(() {
              if (subscriptionController.errorMessage.value.isNotEmpty) {
                return Container(
                  padding: EdgeInsets.all(16),
                  margin: EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: AppTheme.errorColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.errorColor.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: AppTheme.errorColor,
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          subscriptionController.errorMessage.value,
                          style: TextStyle(
                            color: AppTheme.errorColor,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return SizedBox.shrink();
            }),
            AnimatedGradientButton(
              onPressed: subscriptionController.isLoading.value
                  ? null
                  : () => subscriptionController.subscribe(),
              isLoading: subscriptionController.isLoading.value,
              text: 'Start Free Trial',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterSection() {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.security_rounded,
                  size: 16,
                  color: AppTheme.subtextColor,
                ),
                SizedBox(width: 8),
                Text(
                  'Secure payment • Cancel anytime',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.subtextColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            GestureDetector(
              onTap: () => _showTermsAndConditions(),
              child: Text(
                'Terms of Service • Privacy Policy',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.subtextColor,
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showTermsAndConditions() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Terms and Conditions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textColor,
                ),
              ),
              SizedBox(height: 16),
              Container(
                constraints: BoxConstraints(maxHeight: 300),
                child: SingleChildScrollView(
                  child: Text(
                    'By using BBaKids, you agree to our terms of service. '
                    'Your subscription will automatically renew unless cancelled. '
                    'All content is protected by copyright and is intended for '
                    'personal use only. We are committed to providing safe, '
                    'age-appropriate content for children.\n\n'
                    'You can cancel your subscription at any time through your '
                    'account settings. Refunds are available within 7 days of '
                    'purchase. For support, contact us at support@bbakids.com.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.subtextColor,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    'Got it',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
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
}