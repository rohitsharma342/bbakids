import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:bbakids/services/api_service.dart';
import 'package:bbakids/models/video_model.dart';

class FeedController extends GetxController {
  var videos = <VideoModel>[].obs;
  var currentVideoIndex = 0.obs;
  var isLoading = true.obs;
  VideoPlayerController? videoController;
  
  @override
  void onInit() {
    super.onInit();
    loadFeedVideos();
  }
  
  @override
  void onClose() {
    videoController?.dispose();
    super.onClose();
  }
  
  Future<void> loadFeedVideos() async {
    try {
      isLoading.value = true;
      
      final feedVideos = await ApiService.getVideos();
      videos.value = feedVideos;
      
      if (feedVideos.isNotEmpty) {
        initializeVideoPlayer(0);
      }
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
  
  void initializeVideoPlayer(int index) {
    if (index >= videos.length) return;
    
    videoController?.dispose();
    
    // For demo purposes, using a sample video URL
    videoController = VideoPlayerController.network(
      'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4'
    );
    
    videoController!.initialize().then((_) {
      videoController!.play();
      videoController!.setLooping(true);
    });
  }
  
  void onPageChanged(int index) {
    currentVideoIndex.value = index;
    initializeVideoPlayer(index);
  }
  
  void toggleLike(int index) {
    if (index >= videos.length) return;
    
    final video = videos[index];
    final updatedVideo = video.copyWith(
      isLiked: !video.isLiked,
      isDisliked: false, // Remove dislike if liked
    );
    
    videos[index] = updatedVideo;
    
    Get.snackbar(
      video.isLiked ? 'Removed from likes' : 'Added to likes',
      video.title,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 1),
    );
  }
  
  void toggleDislike(int index) {
    if (index >= videos.length) return;
    
    final video = videos[index];
    final updatedVideo = video.copyWith(
      isDisliked: !video.isDisliked,
      isLiked: false, // Remove like if disliked
    );
    
    videos[index] = updatedVideo;
    
    Get.snackbar(
      video.isDisliked ? 'Removed dislike' : 'Disliked',
      video.title,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 1),
    );
  }
}