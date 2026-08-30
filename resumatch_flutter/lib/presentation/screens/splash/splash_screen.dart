import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_animations.dart';
import '../../../core/constants/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // Wait for animation to complete
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      context.go('/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBlue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo/Icon Animation
            Icon(
              Icons.description_outlined,
              size: 80,
              color: Colors.white,
            )
                .animate()
                .fadeIn(
                  duration: AppAnimations.mediumDuration,
                  curve: AppAnimations.defaultCurve,
                )
                .scaleXY(
                  begin: 0.5,
                  end: 1.0,
                  duration: AppAnimations.longDuration,
                  curve: AppAnimations.bounceCurve,
                ),

            const SizedBox(height: 24),

            // App Name Animation
            Text(
              'ResuMatch AI',
              style: AppTextStyles.heading1.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            )
                .animate(delay: 200.ms)
                .fadeIn(duration: AppAnimations.mediumDuration)
                .slideY(
                  begin: 0.3,
                  end: 0,
                  duration: AppAnimations.mediumDuration,
                  curve: AppAnimations.defaultCurve,
                ),

            const SizedBox(height: 8),

            // Tagline Animation
            Text(
              'AI-Powered Resume Optimization',
              style: AppTextStyles.bodyMedium.copyWith(
                color: Colors.white70,
              ),
            )
                .animate(delay: 400.ms)
                .fadeIn(duration: AppAnimations.mediumDuration)
                .slideY(
                  begin: 0.3,
                  end: 0,
                  duration: AppAnimations.mediumDuration,
                  curve: AppAnimations.defaultCurve,
                ),
          ],
        ),
      ),
    );
  }
}
