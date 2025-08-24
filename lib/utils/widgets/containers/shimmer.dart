import 'package:flutter/material.dart';

class ElegantShimmerWidget extends StatefulWidget {
  final double? width;
  final double? shrinkWidth;
  final double? stretchWidth;
  final double height;
  final BorderRadius borderRadius;
  final BoxShape? shape;
  final bool enableStretch;

  const ElegantShimmerWidget({
    super.key,
    this.width,
    this.shrinkWidth,
    this.stretchWidth,
    this.height = 12,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
    this.shape,
    this.enableStretch = false,
  });

  @override
  ElegantShimmerWidgetState createState() => ElegantShimmerWidgetState();
}

class ElegantShimmerWidgetState extends State<ElegantShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _widthAnimation;
  late Animation<double> translateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true); // Reverse to mimic stretch/shrink cycle

    _shimmerAnimation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _widthAnimation = Tween<double>(
      begin: widget.shrinkWidth ?? widget.width ?? 0.0,
      end: widget.stretchWidth ?? widget.width ?? 0.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutCubic,
      ), // Smooth curve
    );

    // Translation to keep right edge anchored during shrink, mimicking stretch
    translateAnimation = Tween<double>(
      begin:
          (widget.stretchWidth ?? widget.width ?? 0.0) -
          (widget.shrinkWidth ?? widget.width ?? 0.0), // Offset when shrunk
      end: 0.0, // No offset when stretched (right edge anchored)
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutCubic,
      ), // Smooth curve
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0.0, 0.0),
          child: Container(
            width: widget.enableStretch ? _widthAnimation.value : widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              shape: widget.shape ?? BoxShape.rectangle,
              borderRadius: widget.borderRadius,
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.grey[300]!,
                  Colors.grey[100]!,
                  Colors.grey[300]!,
                ],
                stops:
                    [
                      _shimmerAnimation.value - 0.3,
                      _shimmerAnimation.value,
                      _shimmerAnimation.value + 0.3,
                    ].map((stop) => stop.clamp(0.0, 1.0)).toList(),
                transform: GradientRotation(0.3),
              ),
            ),
          ),
        );
      },
    );
  }
}
