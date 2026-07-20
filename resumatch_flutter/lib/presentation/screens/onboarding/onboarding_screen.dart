import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../providers/app_state_provider.dart';
import '../dashboard/dashboard_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingSlide> _slides = const [
    OnboardingSlide(
      title: 'Paste any job post, upload your CV',
      description:
          'Simply share the job details and your current resume to begin the AI optimization process.',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBM7Lt_2ACyO7-ae40zrUwv0hqlOwSJyklo7VRCSyDDyZ8P-eESXb-O9ibIEtYwNOrtyCN9F-S5dGFQBYJTM-_CvIfkj0C5AVXlxfIiLBqxxv2RZq7PKQbhtpKqIEuU7txNIGWMNJb-XIKfV7yuWVvZhOfihMoI-jKpShgs5EymG_Cnh5884TTouUR-QfQMka86yAQre-xSIcnUOuybHhbXyL9-bhXv0AoR96Y4vNn_qDtXo1TtofasMw',
    ),
    OnboardingSlide(
      title: 'AI matches your skills to the role',
      description:
          'Our advanced career engine analyzes keywords and identifies exactly what hiring managers are looking for.',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuD9pB1KZ5PWy6_IwpLqmuIaqkvWzoUFOkuytIMkf0UTIX_awYIxzQbDZTnQJ3liBCGXjpKrff9saswLB1T8j-UzpTYNJBmMj6o-9_KuqPH_5o3LGb0A8TRK1PaVThmZ3PUPtFaEfTOwzCdTE-VI42BPFFMTrAV7twwYB6D67MKPZwiGO9eRxtqNT9w9pmHJf32F6i92UGK1GWwzXOqgywBYMvPQr51nPzVLpeklYZiwbttFXEJlPVA9Bw',
    ),
    OnboardingSlide(
      title: 'Get 2 ready-to-send PDF resumes',
      description:
          'Receive tailored versions of your resume optimized for both humans and ATS systems in seconds.',
      image:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDvvE0hSQ6A9jaAk-ZbqHJEQIvCmFlEa-cSvDxiEZHefQvH0vcrAXHSjXkEf2lnO6_XbtWmrk141XmXaE98-ZTm7W_Z9Vo4pa8161aLseRVa8frDJZd3OA6q2fxMHOxZPSQOyIE0cz7OLekokyLbm2guF29SD9QTQQpMT0BuIEtZzMj-bta_n4Ehi3W9b77cqAuAzIVoCBUYUk_nZLnbUVEvI3MxdgziK4fLe94yJXmsD9ARI9JCpSeSg',
    ),
  ];

  void _handleNext() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _completeOnboarding() {
    final appState = context.read<AppStateProvider>();
    appState.completeOnboarding();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.spacing6),
                child: TextButton(
                  onPressed: _completeOnboarding,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.slate500,
                      fontWeight: AppTextStyles.semibold,
                    ),
                  ),
                ),
              ),
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemCount: _slides.length,
                itemBuilder: (context, index) {
                  return _OnboardingPage(slide: _slides[index]);
                },
              ),
            ),

            // Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.spacing1),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.primaryBlue
                        : AppColors.slate200,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.spacing6),

            // Button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.spacing6),
              child: SizedBox(
                width: double.infinity,
                height: AppSpacing.buttonHeightLg,
                child: ElevatedButton(
                  onPressed: _handleNext,
                  child: Text(_currentPage == _slides.length - 1
                      ? 'Get Started'
                      : 'Next'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class _OnboardingPage extends StatelessWidget {
  final OnboardingSlide slide;

  const _OnboardingPage({required this.slide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.spacing6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 400, maxHeight: 400),
            padding: const EdgeInsets.all(AppSpacing.spacing6),
            decoration: BoxDecoration(
              color: AppColors.slate50,
              borderRadius: BorderRadius.circular(AppSpacing.radius2xl),
              border: Border.all(color: AppColors.slate100),
            ),
            child: Image.network(
              slide.image,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 100),
            ),
          ),

          const SizedBox(height: AppSpacing.spacing8),

          // Text Content
          Text(
            slide.title,
            style: AppTextStyles.heading2,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.spacing4),

          Text(
            slide.description,
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.slate500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class OnboardingSlide {
  final String title;
  final String description;
  final String image;

  const OnboardingSlide({
    required this.title,
    required this.description,
    required this.image,
  });
}
