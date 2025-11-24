import 'package:flutter/material.dart';
import 'package:bbakids/utils/kid_theme_colors.dart';
import 'package:bbakids/utils/animations.dart';

class QuickAccessButtons extends StatefulWidget {
  final VoidCallback onFavorites;
  final VoidCallback onRecent;
  final VoidCallback onDownloads;
  final VoidCallback onPlaylists;

  const QuickAccessButtons({
    Key? key,
    required this.onFavorites,
    required this.onRecent,
    required this.onDownloads,
    required this.onPlaylists,
  }) : super(key: key);

  @override
  _QuickAccessButtonsState createState() => _QuickAccessButtonsState();
}

class _QuickAccessButtonsState extends State<QuickAccessButtons>
    with TickerProviderStateMixin {
  late List<AnimationController> _animationControllers;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();
    _animationControllers = List.generate(
      4,
      (index) => AnimationController(
        duration: AppAnimations.mediumDuration,
        vsync: this,
      ),
    );
    
    _scaleAnimations = _animationControllers
        .map((controller) => Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(CurvedAnimation(
              parent: controller,
              curve: AppAnimations.bouncyCurve,
            )))
        .toList();
    
    // Stagger the animations
    for (int i = 0; i < _animationControllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) {
          _animationControllers[i].forward();
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      _QuickAccessButtonData(
        icon: Icons.favorite,
        label: 'Favorites',
        color: KidThemeColors.accentPink,
        onTap: widget.onFavorites,
      ),
      _QuickAccessButtonData(
        icon: Icons.history,
        label: 'Recent',
        color: KidThemeColors.accentBlue,
        onTap: widget.onRecent,
      ),
      _QuickAccessButtonData(
        icon: Icons.download,
        label: 'Downloads',
        color: KidThemeColors.accentGreen,
        onTap: widget.onDownloads,
      ),
      _QuickAccessButtonData(
        icon: Icons.playlist_play,
        label: 'Playlists',
        color: KidThemeColors.accentYellow,
        onTap: widget.onPlaylists,
      ),
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: buttons.asMap().entries.map((entry) {
          final index = entry.key;
          final button = entry.value;
          
          return AnimatedBuilder(
            animation: _scaleAnimations[index],
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimations[index].value,
                child: _buildQuickAccessButton(button, index),
              );
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildQuickAccessButton(_QuickAccessButtonData button, int index) {
    return GestureDetector(
      onTap: () {
        _animationControllers[index].reverse().then((_) {
          _animationControllers[index].forward();
        });
        button.onTap();
      },
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: button.color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: button.color.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: button.color.withOpacity(0.2),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              button.icon,
              color: button.color,
              size: 28,
            ),
          ),
          SizedBox(height: 8),
          Text(
            button.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: KidThemeColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAccessButtonData {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  _QuickAccessButtonData({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}