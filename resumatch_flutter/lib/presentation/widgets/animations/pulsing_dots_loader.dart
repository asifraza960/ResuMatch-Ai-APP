import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// Pulsing dots loader animation (3 dots that pulse sequentially)
class PulsingDotsLoader extends StatefulWidget {
  final Color color;
  final double size;
  final Duration duration;

  const PulsingDotsLoader({
    super.key,
    this.color = AppColors.primaryBlue,
    this.size = 12.0,
    this.duration = const Duration(milliseconds: 1200),
  });

  @override
  State<PulsingDotsLoader> createState() => _PulsingDotsLoaderState();
}

class _PulsingDotsLoaderState extends State<PulsingDotsLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat();

    // Create staggered animations for 3 dots
    _animations = List.generate(3, (index) {
      final delay = index * 0.2; // 20% offset between dots
      return Tween<double>(begin: 0.4, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            delay,
            delay + 0.4,
            curve: Curves.easeInOut,
          ),
        ),
      );
    });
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
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.size * 0.3),
              child: Opacity(
                opacity: _animations[index].value,
                child: Transform.scale(
                  scale: _animations[index].value,
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      color: widget.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
