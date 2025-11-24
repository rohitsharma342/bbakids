import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:bbakids/utils/constants.dart';
import 'package:bbakids/models/video_model.dart';

class ApiService {
  static const String baseUrl = Constants.baseUrl;
  
  // Static data for demo purposes with working video URLs
  static List<VideoModel> getStaticVideos() {
    return [
      VideoModel(
        id: '1',
        title: 'Fun Learning ABC Song',
        thumbnail: 'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
        duration: '2:30',
        category: 'Educational',
        ageGroup: '2-4',
        views: 1250,
      ),
      VideoModel(
        id: '2',
        title: 'Colorful Numbers Dance',
        thumbnail: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
        duration: '3:15',
        category: 'Learning',
        ageGroup: '0-2',
        views: 890,
      ),
      VideoModel(
        id: '3',
        title: 'Happy Animal Stories',
        thumbnail: 'https://images.unsplash.com/photo-1425082661705-1834bfd09dca?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
        duration: '4:20',
        category: 'Stories',
        ageGroup: '4-8',
        views: 2100,
      ),
      VideoModel(
        id: '4',
        title: 'Nursery Rhyme Collection',
        thumbnail: 'https://images.unsplash.com/photo-1544717297-fa95b6ee9643?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
        duration: '5:45',
        category: 'Rhymes',
        ageGroup: '2-4',
        views: 3200,
      ),
      VideoModel(
        id: '5',
        title: 'Interactive Shape Games',
        thumbnail: 'https://images.unsplash.com/photo-1596464716127-f2a82984de30?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
        duration: '3:30',
        category: 'Games',
        ageGroup: '4-8',
        views: 1800,
      ),
      VideoModel(
        id: '6',
        title: 'Cartoon Adventure Time',
        thumbnail: 'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
        duration: '6:10',
        category: 'Cartoons',
        ageGroup: '8+',
        views: 4500,
      ),
      VideoModel(
        id: '7',
        title: 'Science Fun Experiments',
        thumbnail: 'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
        duration: '4:45',
        category: 'Science',
        ageGroup: '4-8',
        views: 1650,
      ),
      VideoModel(
        id: '8',
        title: 'Musical Instruments Tour',
        thumbnail: 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=300&fit=crop',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4',
        duration: '3:20',
        category: 'Music',
        ageGroup: '2-4',
        views: 2300,
      ),
    ];
  }
  
  static Future<bool> sendOTP(String phoneNumber) async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 2));
    return true;
  }
  
  static Future<bool> verifyOTP(String phoneNumber, String otp) async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    return otp == '123456'; // Demo OTP
  }
  
  static Future<bool> createChildProfile(String name, String ageGroup) async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    return true;
  }
  
  static Future<bool> processPayment(String planId) async {
    // Simulate payment processing
    await Future.delayed(Duration(seconds: 3));
    return true;
  }
  
  static Future<List<VideoModel>> getVideos() async {
    // Simulate API call
    await Future.delayed(Duration(milliseconds: 500));
    return getStaticVideos();
  }
  
  static Future<List<VideoModel>> getVideosByCategory(String category) async {
    // Simulate API call
    await Future.delayed(Duration(milliseconds: 300));
    final allVideos = getStaticVideos();
    return allVideos.where((video) => video.category == category).toList();
  }
}