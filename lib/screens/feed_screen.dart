import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:bbakids/controller/feed_controller.dart';
import 'package:bbakids/widgets/bottom_nav_bar.dart';
import 'package:bbakids/utils/app_theme.dart';

class FeedScreen extends StatelessWidget {
  final FeedController feedController = Get.find<FeedController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        if (feedController.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: AppTheme.primaryColor,
            ),
          );
        }
        
        if (feedController.videos.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.video_library_outlined,
                  size: 80,
                  color: Colors.white54,
                ),
                SizedBox(height: 20),
                Text(
                  'No videos available',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          );
        }
        
        return PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: feedController.videos.length,
          onPageChanged: feedController.onPageChanged,
          itemBuilder: (context, index) {
            final video = feedController.videos[index];
            return _buildVideoPage(video, index);
          },
        );
      }),
      bottomNavigationBar: BottomNavBar(),
    );
  }

  Widget _buildVideoPage(video, int index) {
    return Stack(
      children: [
        // Video Player (placeholder for demo)
        Center(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(video.thumbnail),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: Icon(
                  Icons.play_circle_filled,
                  size: 80,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ),
          ),
        ),
        
        // Right side controls
        Positioned(
          right: 16,
          bottom: 120,
          child: Column(
            children: [
              _buildActionButton(
                icon: video.isLiked ? Icons.favorite : Icons.favorite_border,
                color: video.isLiked ? Colors.red : Colors.white,
                onTap: () => feedController.toggleLike(index),
              ),
              SizedBox(height: 24),
              _buildActionButton(
                icon: video.isDisliked ? Icons.thumb_down : Icons.thumb_down_outlined,
                color: video.isDisliked ? AppTheme.primaryColor : Colors.white,
                onTap: () => feedController.toggleDislike(index),
              ),
              SizedBox(height: 24),
              _buildActionButton(
                icon: Icons.share_outlined,
                color: Colors.white,
                onTap: () => _shareVideo(video),
              ),
            ],
          ),
        ),
        
        // Bottom info
        Positioned(
          left: 16,
          right: 80,
          bottom: 120,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                video.title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.remove_red_eye,
                    color: Colors.white70,
                    size: 16,
                  ),
                  SizedBox(width: 4),
                  Text(
                    '${video.views} views',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(width: 16),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      video.category,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: color,
          size: 28,
        ),
      ),
    );
  }

  void _shareVideo(video) {
    Get.snackbar(
      'Share',
      'Sharing ${video.title}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black54,
      colorText: Colors.white,
    );
  }
}