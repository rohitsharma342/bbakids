import 'package:flutter/material.dart';

class AppAnimations {
  // Duration constants
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 400);
  static const Duration longDuration = Duration(milliseconds: 600);
  static const Duration extraLongDuration = Duration(milliseconds: 800);
  
  // Curve constants - Kid-friendly, bouncy animations
  static const Curve smoothCurve = Curves.easeInOutCubic;
  static const Curve bouncyCurve = Curves.elasticOut;
  static const Curve quickCurve = Curves.easeOutQuart;
  static const Curve gentleCurve = Curves.easeInOut;
  static const Curve playfulCurve = Curves.bounceOut;
  
  // Common animation configurations
  static const Curve slideInCurve = Curves.easeOutBack;
  static const Curve slideOutCurve = Curves.easeInBack;
  static const Curve scaleCurve = Curves.elasticOut;
  static const Curve fadeCurve = Curves.easeInOut;
  
  // Page transition animations
  static PageRouteBuilder<T> createSlideTransition<T>({
    required Widget child,
    required RouteSettings settings,
    Offset begin = const Offset(1.0, 0.0),
    Offset end = Offset.zero,
    Duration duration = mediumDuration,
    Curve curve = smoothCurve,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        final offsetAnimation = animation.drive(tween);
        
        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },
    );
  }
  
  static PageRouteBuilder<T> createScaleTransition<T>({
    required Widget child,
    required RouteSettings settings,
    double begin = 0.0,
    double end = 1.0,
    Duration duration = mediumDuration,
    Curve curve = bouncyCurve,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        final scaleAnimation = animation.drive(tween);
        
        return ScaleTransition(
          scale: scaleAnimation,
          child: child,
        );
      },
    );
  }
  
  static PageRouteBuilder<T> createFadeTransition<T>({
    required Widget child,
    required RouteSettings settings,
    double begin = 0.0,
    double end = 1.0,
    Duration duration = mediumDuration,
    Curve curve = fadeCurve,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        final fadeAnimation = animation.drive(tween);
        
        return FadeTransition(
          opacity: fadeAnimation,
          child: child,
        );
      },
    );
  }
  
  // Combined transitions for more playful effects
  static PageRouteBuilder<T> createPlayfulTransition<T>({
    required Widget child,
    required RouteSettings settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionDuration: longDuration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Combine slide, scale, and fade for a playful effect
        final slideAnimation = Tween(
          begin: const Offset(0.0, 1.0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Interval(0.0, 0.6, curve: slideInCurve),
        ));
        
        final scaleAnimation = Tween(
          begin: 0.8,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Interval(0.2, 1.0, curve: bouncyCurve),
        ));
        
        final fadeAnimation = Tween(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Interval(0.0, 0.4, curve: fadeCurve),
        ));
        
        return SlideTransition(
          position: slideAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: child,
            ),
          ),
        );
      },
    );
  }
  
  // Widget animation helpers
  static Widget createBounceInWidget({
    required Widget child,
    required AnimationController controller,
    Duration delay = Duration.zero,
  }) {
    final animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Interval(
        delay.inMilliseconds / controller.duration!.inMilliseconds,
        1.0,
        curve: bouncyCurve,
      ),
    ));
    
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.scale(
          scale: animation.value,
          child: child,
        );
      },
      child: child,
    );
  }
  
  static Widget createSlideInWidget({
    required Widget child,
    required AnimationController controller,
    Offset begin = const Offset(0.0, 1.0),
    Duration delay = Duration.zero,
  }) {
    final animation = Tween<Offset>(
      begin: begin,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Interval(
        delay.inMilliseconds / controller.duration!.inMilliseconds,
        1.0,
        curve: slideInCurve,
      ),
    ));
    
    return SlideTransition(
      position: animation,
      child: child,
    );
  }
  
  static Widget createFadeInWidget({
    required Widget child,
    required AnimationController controller,
    Duration delay = Duration.zero,
  }) {
    final animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Interval(
        delay.inMilliseconds / controller.duration!.inMilliseconds,
        1.0,
        curve: fadeCurve,
      ),
    ));
    
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }
  
  // Staggered animation helper
  static List<Widget> createStaggeredList({
    required List<Widget> children,
    required AnimationController controller,
    Duration staggerDelay = const Duration(milliseconds: 100),
    Curve curve = smoothCurve,
  }) {
    return children.asMap().entries.map((entry) {
      final index = entry.key;
      final child = entry.value;
      final delay = Duration(milliseconds: index * staggerDelay.inMilliseconds);
      
      return createSlideInWidget(
        child: child,
        controller: controller,
        delay: delay,
      );
    }).toList();
  }
  
  // Pulse animation for attention-grabbing elements
  static Widget createPulseWidget({
    required Widget child,
    required AnimationController controller,
    double minScale = 0.95,
    double maxScale = 1.05,
  }) {
    final animation = Tween<double>(
      begin: minScale,
      end: maxScale,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: gentleCurve,
    ));
    
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.scale(
          scale: animation.value,
          child: child,
        );
      },
      child: child,
    );
  }
  
  // Shake animation for error states
  static Widget createShakeWidget({
    required Widget child,
    required AnimationController controller,
    double offset = 10.0,
  }) {
    final animation = Tween<double>(
      begin: -1.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.elasticIn,
    ));
    
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(animation.value * offset, 0),
          child: child,
        );
      },
      child: child,
    );
  }
}