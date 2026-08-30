import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_animations.dart';
import '../../../core/utils/animation_utils.dart';

/// Reusable widget for staggered list item animations
class StaggeredListAnimation extends StatelessWidget {
  final Widget child;
  final int index;
  final Duration? delay;
  final Axis axis;

  const StaggeredListAnimation({
    super.key,
    required this.child,
    required this.index,
    this.delay,
    this.axis = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    if (AnimationUtils.shouldReduceMotion(context)) {
      return child;
    }

    final itemDelay = delay ?? AnimationUtils.getStaggerDelay(index);

    return Animate(
      effects: [
        FadeEffect(
          delay: itemDelay,
          duration: AppAnimations.mediumDuration,
          curve: AppAnimations.defaultCurve,
        ),
        SlideEffect(
          delay: itemDelay,
          duration: AppAnimations.mediumDuration,
          curve: AppAnimations.defaultCurve,
          begin: axis == Axis.vertical
              ? const Offset(0, 0.3)
              : const Offset(0.3, 0),
          end: Offset.zero,
        ),
      ],
      child: child,
    );
  }
}
