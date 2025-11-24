import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bbakids/controller/home_controller.dart';
import 'package:bbakids/widgets/video_carousel.dart';
import 'package:bbakids/widgets/bottom_nav_bar.dart';
import 'package:bbakids/widgets/hero_banner_widget.dart';
import 'package:bbakids/widgets/animated_category_tabs.dart';
import 'package:bbakids/widgets/featured_content_section.dart';
import 'package:bbakids/widgets/quick_access_buttons.dart';
import 'package:bbakids/widgets/kid_friendly_search_bar.dart';
import 'package:bbakids/widgets/animated_loading_widget.dart';
import 'package:bbakids/utils/app_theme.dart';
import 'package:bbakids/utils/kid_theme_colors.dart';
import 'package:bbakids/utils/constants.dart';
import 'package:bbakids/utils/animations.dart';

class HomeScreen extends StatelessWidget {
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KidThemeColors.backgroundGradientStart,
      body: SafeArea(
        child: Obx(() {
          if (homeController.isLoading.value) {
            return AnimatedLoadingWidget();
          }
          
          return RefreshIndicator(
            onRefresh: () => homeController.refreshVideos(),
            color: KidThemeColors.primaryBright,
            child: CustomScrollView(
              slivers: [
                _buildSliverAppBar(),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      HeroBannerWidget(
                        onWatchNow: () => homeController.changeTab(1),
                      ),
                      SizedBox(height: 16),
                      QuickAccessButtons(
                        onFavorites: () => _showFavorites(),
                        onRecent: () => _showRecent(),
                        onDownloads: () => _showDownloads(),
                        onPlaylists: () => _showPlaylists(),
                      ),
                      SizedBox(height: 20),
                      FeaturedContentSection(
                        videos: homeController.featuredVideos,
                        onVideoTap: homeController.onVideoTap,
                      ),
                      SizedBox(height: 24),
                      AnimatedCategoryTabs(
                        categories: Constants.videoCategories,
                        selectedCategory: homeController.selectedCategory.value,
                        onCategorySelected: homeController.selectCategory,
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
                ..._buildVideoCarouselSlivers(),
                SliverToBoxAdapter(
                  child: SizedBox(height: 100),
                ),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: BottomNavBar(),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 80,
      floating: true,
      pinned: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                KidThemeColors.backgroundGradientStart,
                KidThemeColors.backgroundGradientEnd.withOpacity(0.8),
              ],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: KidThemeColors.primaryBright,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: KidThemeColors.primaryBright.withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.play_circle_filled,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        Constants.appName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: KidThemeColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Fun & Safe Videos',
                        style: TextStyle(
                          fontSize: 12,
                          color: KidThemeColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                KidFriendlySearchBar(
                  onSearch: _showSearch,
                ),
                SizedBox(width: 12),
                GestureDetector(
                  onTap: () => Get.toNamed('/profile'),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: KidThemeColors.accentYellow,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.person_outline,
                      color: KidThemeColors.textPrimary,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBanner() {
    return Container(
      height: 160,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Icon(
              Icons.play_circle_outline,
              size: 120,
              color: Colors.white.withOpacity(0.2),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to BBaKids!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Discover amazing videos\ntailored for your child',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => homeController.changeTab(1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryColor,
                  ),
                  child: Text('Watch Now'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildVideoCarouselSlivers() {
    return Constants.videoCategories.map((category) {
      final videos = homeController.categorizedVideos[category] ?? [];
      
      if (videos.isEmpty) {
        return SliverToBoxAdapter(child: SizedBox.shrink());
      }
      
      return SliverToBoxAdapter(
        child: AnimatedContainer(
          duration: AppAnimations.mediumDuration,
          curve: AppAnimations.smoothCurve,
          padding: EdgeInsets.only(bottom: 24),
          child: VideoCarousel(
            title: category,
            videos: videos,
            onVideoTap: homeController.onVideoTap,
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildVideoCarousels() {
    return Constants.videoCategories.map((category) {
      final videos = homeController.categorizedVideos[category] ?? [];
      
      if (videos.isEmpty) {
        return SizedBox.shrink();
      }
      
      return Padding(
        padding: EdgeInsets.only(bottom: 24),
        child: VideoCarousel(
          title: category,
          videos: videos,
          onVideoTap: homeController.onVideoTap,
        ),
      );
    }).toList();
  }

  void _showSearch() {
    Get.bottomSheet(
      Container(
        height: 400,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              KidThemeColors.backgroundGradientStart,
              KidThemeColors.backgroundGradientEnd,
            ],
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: KidThemeColors.textSecondary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                hintText: 'What do you want to watch?',
                hintStyle: TextStyle(color: KidThemeColors.textSecondary),
                prefixIcon: Icon(
                  Icons.search,
                  color: KidThemeColors.primaryBright,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: 24),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: KidThemeColors.accentYellow.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.search,
                    size: 48,
                    color: KidThemeColors.primaryBright,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Search Coming Soon!',
                    style: TextStyle(
                      color: KidThemeColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'We\'re working on making it easier\nto find your favorite videos',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: KidThemeColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _showFavorites() {
    Get.snackbar(
      'Favorites',
      'Your favorite videos will appear here',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: KidThemeColors.primaryBright,
      colorText: Colors.white,
    );
  }

  void _showRecent() {
    Get.snackbar(
      'Recent',
      'Recently watched videos will appear here',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: KidThemeColors.primaryBright,
      colorText: Colors.white,
    );
  }

  void _showDownloads() {
    Get.snackbar(
      'Downloads',
      'Downloaded videos will appear here',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: KidThemeColors.primaryBright,
      colorText: Colors.white,
    );
  }

  void _showPlaylists() {
    Get.snackbar(
      'Playlists',
      'Your playlists will appear here',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: KidThemeColors.primaryBright,
      colorText: Colors.white,
    );
  }
}