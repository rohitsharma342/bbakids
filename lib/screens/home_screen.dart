import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bbakids/controller/home_controller.dart';
import 'package:bbakids/widgets/video_carousel.dart';
import 'package:bbakids/widgets/bottom_nav_bar.dart';
import 'package:bbakids/utils/app_theme.dart';
import 'package:bbakids/utils/constants.dart';

class HomeScreen extends StatelessWidget {
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.play_circle_filled,
              color: AppTheme.primaryColor,
              size: 28,
            ),
            SizedBox(width: 8),
            Text(
              Constants.appName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () => _showSearch(),
          ),
          IconButton(
            icon: Icon(Icons.person_outline),
            onPressed: () => Get.toNamed('/profile'),
          ),
        ],
      ),
      body: Obx(() {
        if (homeController.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: AppTheme.primaryColor,
            ),
          );
        }
        
        return RefreshIndicator(
          onRefresh: () => homeController.refreshVideos(),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBanner(),
                SizedBox(height: 20),
                ..._buildVideoCarousels(),
                SizedBox(height: 100), // Space for bottom nav
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: BottomNavBar(),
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
        height: 300,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search videos...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Search feature coming soon!',
              style: TextStyle(
                color: AppTheme.subtextColor,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}