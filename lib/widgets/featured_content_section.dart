import 'package:flutter/material.dart';
import 'package:bbakids/models/video_model.dart';
import 'package:bbakids/utils/kid_theme_colors.dart';
import 'package:bbakids/utils/animations.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FeaturedContentSection extends StatefulWidget {
  final List<VideoModel> videos;
  final Function(VideoModel) onVideoTap;

  const FeaturedContentSection({
    Key? key,
    required this.videos,
    required this.onVideoTap,
  }) : super(key: key);

  @override
  _FeaturedContentSectionState createState() => _FeaturedContentSectionState();
}

class _FeaturedContentSectionState extends State<FeaturedContentSection>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
    _animationController = AnimationController(
      duration: AppAnimations.mediumDuration,
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.videos.isEmpty) {
      return SizedBox.shrink();
    }

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Opacity(
          opacity: _animationController.value,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: KidThemeColors.accentYellow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.star,
                        color: KidThemeColors.textPrimary,
                        size: 20,
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Featured for You',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: KidThemeColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                height: 200,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: widget.videos.length,
                  itemBuilder: (context, index) {
                    final video = widget.videos[index];
                    return _buildFeaturedCard(video, index);
                  },
                ),
              ),
              SizedBox(height: 12),
              _buildPageIndicator(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFeaturedCard(VideoModel video, int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double value = 1.0;
        if (_pageController.position.haveDimensions) {
          value = _pageController.page! - index;
          value = (1 - (value.abs() * 0.1)).clamp(0.0, 1.0);
        }
        
        return Transform.scale(
          scale: value,
          child: GestureDetector(
            onTap: () => widget.onVideoTap(video),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: video.thumbnail,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: KidThemeColors.backgroundLight,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: KidThemeColors.primaryBright,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: KidThemeColors.backgroundLight,
                        child: Icon(
                          Icons.error,
                          color: KidThemeColors.textSecondary,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: KidThemeColors.accentYellow,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              video.category,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: KidThemeColors.textPrimary,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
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
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.remove_red_eye,
                                color: Colors.white70,
                                size: 14,
                              ),
                              SizedBox(width: 4),
                              Text(
                                '${video.views} views',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: KidThemeColors.primaryBright,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.play_arrow,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.videos.length,
        (index) => AnimatedContainer(
          duration: AppAnimations.shortDuration,
          margin: EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == index ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? KidThemeColors.primaryBright
                : KidThemeColors.borderLight,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}