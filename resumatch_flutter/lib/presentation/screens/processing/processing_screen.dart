import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_animations.dart';
import '../../../core/errors/api_exception.dart';
import '../../providers/optimization_provider.dart';
import '../../providers/wizard_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/animations/pulsing_dots_loader.dart';
import '../../widgets/animations/typewriter_text.dart';

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  Timer? _statusTimer;
  int _currentStatusIndex = 0;
  double _progress = 0.0;
  bool _showTypewriter = true;
  bool _navigated = false;

  final List<String> _statusMessages = [
    'Analyzing job requirements...',
    'Optimizing keywords for ATS...',
    'Scoring experience relevance...',
    'Formatting bullet points...',
    'Finalizing your career profile...',
  ];

  @override
  void initState() {
    super.initState();

    _statusTimer = Timer.periodic(const Duration(milliseconds: 2800), (timer) {
      if (mounted && !_navigated) {
        setState(() => _showTypewriter = false);
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted && !_navigated) {
            setState(() {
              _currentStatusIndex = (_currentStatusIndex + 1) % _statusMessages.length;
              _showTypewriter = true;
            });
          }
        });
      }
    });

    _performAnalysis();
  }

  @override
  void dispose() {
    _statusTimer?.cancel();
    super.dispose();
  }

  Future<void> _performAnalysis() async {
    try {
      final wizardProvider = context.read<WizardProvider>();
      await wizardProvider.analyzeResume();

      if (mounted && !_navigated) {
        _navigateToResults();
      }
    } on ApiException catch (e) {
      if (mounted && !_navigated) {
        _showErrorAndNavigate(e);
      }
    } catch (e) {
      if (mounted && !_navigated) {
        _showErrorAndNavigate(const ApiException(
          message: 'Failed to analyze resume. Please try again.',
          code: 'ANALYSIS_ERROR',
        ));
      }
    }

    _statusTimer?.cancel();
    setState(() => _progress = 1.0);
  }

  void _navigateToResults() {
    if (_navigated) return;
    _navigated = true;

    final provider = context.read<OptimizationProvider>();
    final wizardProvider = context.read<WizardProvider>();
    final result = wizardProvider.analysisResult;
    if (result != null) {
      provider.setCurrentAnalysis(result);
    }

    if (mounted) {
      context.pushReplacement('/analysis-complete');
    }
  }

  void _showErrorAndNavigate(ApiException error) {
    if (_navigated) return;
    _navigated = true;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(error.message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && Navigator.of(context).canPop()) {
        context.pop();
      } else if (mounted) {
        context.go('/dashboard');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Analyzing',
        showBackButton: true,
        onBackPressed: () {
          _statusTimer?.cancel();
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/dashboard');
          }
        },
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.spacing6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primaryBlue.withValues(alpha: 0.1),
                      AppColors.primaryBlue.withValues(alpha: 0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Center(
                  child: const Icon(
                    Icons.psychology,
                    size: 64,
                    color: AppColors.primaryBlue,
                  )
                    .animate(onPlay: (controller) => controller.repeat())
                    .scaleXY(
                      begin: 0.9,
                      end: 1.1,
                      duration: 2000.ms,
                      curve: Curves.easeInOut,
                    )
                    .then()
                    .scaleXY(
                      begin: 1.1,
                      end: 0.9,
                      duration: 2000.ms,
                      curve: Curves.easeInOut,
                    ),
                ),
              ),

              const SizedBox(height: AppSpacing.spacing8),
              const PulsingDotsLoader(),
              const SizedBox(height: AppSpacing.spacing6),
              Text(
                'Processing...',
                style: AppTextStyles.heading3
                    .copyWith(color: AppColors.primaryBlue),
              )
                .animate()
                .fadeIn(duration: AppAnimations.shortDuration)
                .slideY(begin: 0.2, end: 0),
              const SizedBox(height: AppSpacing.spacing4),
              SizedBox(
                height: 60,
                child: Center(
                  child: _showTypewriter
                      ? TypewriterText(
                          key: ValueKey(_currentStatusIndex),
                          text: _statusMessages[_currentStatusIndex],
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: AppTextStyles.semibold,
                          ),
                          duration: const Duration(milliseconds: 40),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: AppSpacing.spacing2),
              Text(
                'Our AI is carefully analyzing your resume...',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.slate500),
                textAlign: TextAlign.center,
              )
                .animate(delay: 200.ms)
                .fadeIn(duration: AppAnimations.mediumDuration)
                .slideY(begin: 0.2, end: 0),
              const SizedBox(height: AppSpacing.spacing8),
              SizedBox(
                width: 300,
                child: LinearProgressIndicator(
                  value: _progress,
                  minHeight: 8,
                  backgroundColor: AppColors.slate100,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primaryBlue,
                  ),
                ),
              )
                .animate(delay: 300.ms)
                .fadeIn(duration: AppAnimations.mediumDuration)
                .slideY(begin: 0.3, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}

