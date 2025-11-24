import 'package:get/get.dart';
import 'package:bbakids/services/api_service.dart';
import 'package:bbakids/models/video_model.dart';
import 'package:bbakids/models/featured_content_model.dart';
import 'package:bbakids/utils/constants.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var videos = <VideoModel>[].obs;
  var categorizedVideos = <String, List<VideoModel>>{}.obs;
  var currentTabIndex = 0.obs;
  var selectedCategory = 'All'.obs;
  var featuredVideos = <VideoModel>[].obs;
  var featuredContent = <FeaturedContentModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    loadVideos();
    loadFeaturedContent();
  }
  
  Future<void> loadVideos() async {
    try {
      isLoading.value = true;
      
      final allVideos = await ApiService.getVideos();
      videos.value = allVideos;
      
      // Categorize videos
      Map<String, List<VideoModel>> categorized = {};
      
      for (String category in Constants.videoCategories) {
        categorized[category] = allVideos
            .where((video) => video.category == category)
            .toList();
        
        // Add some videos to Popular category based on views
        if (category == 'Popular') {
          categorized[category] = allVideos
              .where((video) => video.views > 1500)
              .toList();
        }
      }
      
      categorizedVideos.value = categorized;
      
      // Set featured videos (top 5 most viewed)
      featuredVideos.value = allVideos
          .where((video) => video.views > 2000)
          .take(5)
          .toList();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load videos. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> loadFeaturedContent() async {
    try {
      // Mock featured content - in real app, this would come from API
      featuredContent.value = [
        FeaturedContentModel(
          id: '1',
          title: 'New Adventures Await!',
          subtitle: 'Discover exciting new stories',
          imageUrl: 'https://via.placeholder.com/400x200',
          actionText: 'Explore Now',
          backgroundColor: '#FF6B6B',
        ),
        FeaturedContentModel(
          id: '2',
          title: 'Learning Made Fun',
          subtitle: 'Educational videos for curious minds',
          imageUrl: 'https://via.placeholder.com/400x200',
          actionText: 'Start Learning',
          backgroundColor: '#4ECDC4',
        ),
      ];
    } catch (e) {
      print('Error loading featured content: $e');
    }
  }
  
  void changeTab(int index) {
    currentTabIndex.value = index;
  }
  
  void selectCategory(String category) {
    selectedCategory.value = category;
  }
  
  void onVideoTap(VideoModel video) {
    // Navigate to video detail or player
    Get.snackbar(
      'Playing',
      video.title,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
  
  Future<void> refreshVideos() async {
    await loadVideos();
    await loadFeaturedContent();
  }
}