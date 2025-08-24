import 'package:flip/utils/models/gesture.dart';
import 'package:flutter/material.dart';
import 'dart:math' show sin, pi;

class GestureTutorialWidget extends StatefulWidget {
  final GestureTutorial tutorial;
  final VoidCallback? onNext;

  const GestureTutorialWidget({super.key, required this.tutorial, this.onNext});

  @override
  State<GestureTutorialWidget> createState() => _GestureTutorialWidgetState();
}

class _GestureTutorialWidgetState extends State<GestureTutorialWidget> {
  bool _animationCompleted = false;

  @override
  Widget build(BuildContext context) {
    Widget animation;

    switch (widget.tutorial.name) {
      case 'flip_left':
        animation = _buildFlipLeftAnimation();
        break;
      case 'swipe_up':
        animation = _buildSwipeUpAnimation();
        break;
      case 'double_tap':
        animation = _buildDoubleTapAnimation();
        break;
      case 'tap_sides':
        animation = _buildSideTapAnimation();
        break;
      case 'long_press':
        animation = _buildLongPressAnimation();
        break;
      default:
        animation = SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 150, width: 150, child: animation),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.tutorial.icon, color: Colors.white),
              SizedBox(width: 8),
              Text(
                widget.tutorial.label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        if (_animationCompleted)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: ElevatedButton(
              onPressed: widget.onNext,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text('Next'),
            ),
          ),
      ],
    );
  }

  Widget _buildFlipLeftAnimation() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 2),
      duration: Duration(seconds: 3),
      onEnd: () {
        setState(() {
          _animationCompleted = true;
        });
      },
      builder: (context, value, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 100,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(100),
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            // Animated hand
            Positioned(
              right: 50 * value,
              child: Icon(Icons.swipe, color: Colors.white, size: 40),
            ),

            // Direction arrow
            Opacity(
              opacity: value > 0.5 ? 1.0 : 0.0,
              child: Icon(Icons.arrow_back, color: Colors.white, size: 30),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSwipeUpAnimation() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(seconds: 3),
      onEnd: () {
        setState(() {
          _animationCompleted = true;
        });
      },
      builder: (context, value, child) {
        // Calculate position for proper bottom-to-top animation
        final position = 70 - (value * 140);

        return Stack(
          alignment: Alignment.center,
          children: [
            // Mock card
            Container(
              width: 100,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(100),
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            // Animated hand (now moves from bottom to top)
            Positioned(
              bottom: position,
              child: Icon(Icons.swipe_up, color: Colors.white, size: 40),
            ),

            // Direction arrow (shows later in the animation)
            Opacity(
              opacity: value > 0.5 ? 1.0 : 0.0,
              child: Icon(Icons.arrow_upward, color: Colors.white, size: 30),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDoubleTapAnimation() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 4),
      duration: Duration(seconds: 3),
      onEnd: () {
        setState(() {
          _animationCompleted = true;
        });
      },
      builder: (context, value, child) {
        // Determine which phase of the animation we're in
        final phase = value.floor();
        final progress = value - phase;

        // First tap (phase 0): finger appears and scales up
        // First tap release (phase 1): finger scales down
        // Second tap (phase 2): finger scales up again
        // Effect (phase 3): show heart with bounce

        double fingerScale = 1.0;
        double heartScale = 1.0;
        bool showHeart = false;
        bool showTapCircle = false;
        double circleOpacity = 0.0;

        if (phase == 0) {
          // First tap down
          fingerScale = 1.0 + (0.2 * progress);
          showTapCircle = progress > 0.3;
          circleOpacity =
              showTapCircle ? min(1.0, max(0.0, (progress - 0.3) * 2)) : 0;
        } else if (phase == 1) {
          // First tap up
          fingerScale = 1.2 - (0.2 * progress);
          showTapCircle = progress < 0.5;
          circleOpacity =
              showTapCircle ? min(1.0, max(0.0, (0.7 - progress) * 2)) : 0;
        } else if (phase == 2) {
          // Second tap down
          fingerScale = 1.0 + (0.2 * progress);
          showTapCircle = progress > 0.3;
          circleOpacity =
              showTapCircle ? min(1.0, max(0.0, (progress - 0.3) * 2)) : 0;
        } else {
          // After second tap - show heart
          showHeart = true;
          heartScale = 1.0 + sin(progress * pi * 2) * 0.2; // Bouncy effect
        }

        return Stack(
          alignment: Alignment.center,
          children: [
            // Mock card
            Container(
              width: 100,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(100),
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            // Tap circles
            if (showTapCircle)
              Opacity(
                opacity: circleOpacity,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha(70),
                  ),
                ),
              ),

            // Finger or heart
            if (!showHeart)
              Transform.scale(
                scale: fingerScale,
                child: Icon(Icons.touch_app, color: Colors.white, size: 40),
              )
            else
              Transform.scale(
                scale: heartScale,
                child: Icon(Icons.favorite, color: Colors.red, size: 40),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSideTapAnimation() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(seconds: 3),
      onEnd: () {
        setState(() {
          _animationCompleted = true;
        });
      },
      builder: (context, value, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Mock card
            Container(
              width: 100,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(100),
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            // Left tap area visualization
            Positioned(
              left: 25,
              child: Opacity(
                opacity: value < 0.5 ? 1.0 : 0.3,
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                  size: 25,
                ),
              ),
            ),

            // Right tap area visualization
            Positioned(
              right: 25,
              child: Opacity(
                opacity: value > 0.5 ? 1.0 : 0.3,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 25,
                ),
              ),
            ),

            // Animated hand
            Positioned(
              left: value < 0.5 ? 35 : 85,
              child: Icon(Icons.touch_app, color: Colors.white, size: 30),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLongPressAnimation() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(seconds: 3),
      onEnd: () {
        setState(() {
          _animationCompleted = true;
        });
      },
      builder: (context, value, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Mock card
            Container(
              width: 100,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(100),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            Icon(Icons.pause, color: Colors.white, size: 30),
          ],
        );
      },
    );
  }

  double min(double a, double b) => a < b ? a : b;
  double max(double a, double b) => a > b ? a : b;
}
