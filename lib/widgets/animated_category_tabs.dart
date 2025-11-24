import 'package:flutter/material.dart';
import 'package:bbakids/utils/kid_theme_colors.dart';
import 'package:bbakids/utils/animations.dart';

class AnimatedCategoryTabs extends StatefulWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  const AnimatedCategoryTabs({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  _AnimatedCategoryTabsState createState() => _AnimatedCategoryTabsState();
}

class _AnimatedCategoryTabsState extends State<AnimatedCategoryTabs>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late List<AnimationController> _tabControllers;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppAnimations.mediumDuration,
      vsync: this,
    );
    
    _tabControllers = List.generate(
      widget.categories.length,
      (index) => AnimationController(
        duration: AppAnimations.shortDuration,
        vsync: this,
      ),
    );
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    for (var controller in _tabControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: widget.categories.length,
        itemBuilder: (context, index) {
          final category = widget.categories[index];
          final isSelected = category == widget.selectedCategory;
          
          return AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(
                  0,
                  (1 - _animationController.value) * 50,
                ),
                child: Opacity(
                  opacity: _animationController.value,
                  child: GestureDetector(
                    onTap: () {
                      _tabControllers[index].forward().then((_) {
                        _tabControllers[index].reverse();
                      });
                      widget.onCategorySelected(category);
                    },
                    child: AnimatedBuilder(
                      animation: _tabControllers[index],
                      builder: (context, child) {
                        return Transform.scale(
                          scale: 1.0 + (_tabControllers[index].value * 0.1),
                          child: Container(
                            margin: EdgeInsets.only(right: 12),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? LinearGradient(
                                      colors: [
                                        KidThemeColors.primaryBright,
                                        KidThemeColors.accentPink,
                                      ],
                                    )
                                  : null,
                              color: isSelected
                                  ? null
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(25),
                              border: isSelected
                                  ? null
                                  : Border.all(
                                      color: KidThemeColors.borderLight,
                                      width: 1,
                                    ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: KidThemeColors.primaryBright
                                            .withOpacity(0.3),
                                        blurRadius: 8,
                                        offset: Offset(0, 2),
                                      ),
                                    ]
                                  : [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 4,
                                        offset: Offset(0, 1),
                                      ),
                                    ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected)
                                  Container(
                                    margin: EdgeInsets.only(right: 8),
                                    child: Icon(
                                      _getCategoryIcon(category),
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                Text(
                                  category,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : KidThemeColors.textPrimary,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'educational':
        return Icons.school;
      case 'entertainment':
        return Icons.movie;
      case 'music':
        return Icons.music_note;
      case 'stories':
        return Icons.book;
      case 'games':
        return Icons.games;
      case 'popular':
        return Icons.trending_up;
      default:
        return Icons.play_circle;
    }
  }
}