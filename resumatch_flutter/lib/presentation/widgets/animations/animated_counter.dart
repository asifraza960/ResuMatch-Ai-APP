import 'package:flutter/material.dart';
import '../../../core/constants/app_animations.dart';

/// Animated number counter (for score reveals)
class AnimatedCounter extends StatelessWidget {
  final int value;
  final TextStyle? style;
  final Duration duration;
  final String suffix;

  const AnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.duration = AppAnimations.longDuration,
    this.suffix = '',
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: duration,
      curve: AppAnimations.emphasizedCurve,
      builder: (context, value, child) {
        return Text(
          '$value$suffix',
          style: style,
        );
      },
    );
  }
}
