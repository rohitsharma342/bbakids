import 'package:get/get.dart';
import 'package:bbakids/services/api_service.dart';
import 'package:bbakids/models/video_model.dart';
import 'package:bbakids/utils/constants.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var videos = <VideoModel>[].obs;
  var categorizedVideos = <String, List<VideoModel>>{}.obs;
  var currentTabIndex = 0.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadVideos();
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
  
  void changeTab(int index) {
    currentTabIndex.value = index;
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
  }
}