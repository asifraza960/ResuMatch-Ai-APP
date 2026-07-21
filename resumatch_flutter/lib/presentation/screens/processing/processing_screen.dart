import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/analysis_result.dart';
import '../../providers/optimization_provider.dart';
import '../../widgets/common/custom_app_bar.dart';

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;
  Timer? _statusTimer;
  Timer? _countdownTimer;
  int _currentStatusIndex = 0;
  int _countdown = 13;
  double _progress = 0.15;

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

    // Rotation animation for icon
    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    // Status message rotation
    _statusTimer = Timer.periodic(const Duration(milliseconds: 2500), (timer) {
      if (mounted) {
        setState(() {
          _currentStatusIndex =
              (_currentStatusIndex + 1) % _statusMessages.length;
        });
      }
    });

    // Countdown and progress
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      print('⏰ Timer tick: countdown=$_countdown, mounted=$mounted');

      if (!mounted) {
        print('⏰ Not mounted, canceling timer');
        timer.cancel();
        return;
      }

      setState(() {
        _countdown--;
        _progress = 0.15 + (0.83 * (13 - _countdown) / 13);
        print('⏰ Updated: countdown=$_countdown, progress=$_progress');
      });

      if (_countdown <= 0) {
        print('⏰ Countdown finished! Canceling timers and navigating...');
        timer.cancel();
        _statusTimer?.cancel();
        _navigateToResults();
      }
    });

    // Simulate API call
    _performAnalysis();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _statusTimer?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }

  Future<void> _performAnalysis() async {
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 13));

      if (mounted) {
        _navigateToResults();
      }
    } catch (e) {
      // Use fallback mock data on error
      if (mounted) {
        _navigateToResults();
      }
    }
  }

  void _navigateToResults() {
    print('🔥 _navigateToResults called!');

    // Create mock analysis result
    const mockResult = AnalysisResult(
      atsScore: 85,
      matchScore: 87,
      resumeQualityScore: 86,
      feedback:
          'Your resume shows strong alignment with the job requirements. Consider emphasizing your leadership experience.',
      keySkillsAdded: [
        'React',
        'Node.js',
        'Team Leadership',
        'Agile',
        'Cloud Architecture'
      ],
      missingKeywords: ['Docker', 'Kubernetes'],
      missingSkills: ['DevOps'],
      weakSections: [],
      grammarImprovements: [],
      optimizedBulletPoints: [],
      proTip: 'Adding "Collaborative Leadership" could boost your match by 5%.',
    );

    print('🔥 Mock result created');

    // Save to provider
    final provider = context.read<OptimizationProvider>();
    provider.setCurrentAnalysis(mockResult);

    print('🔥 Provider updated, about to navigate');

    // Navigate to Analysis Complete screen
    context.pushReplacement('/analysis-complete');

    print('🔥 Navigation called');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Analyzing',
        showBackButton: true,
        onBackPressed: () {
          _countdownTimer?.cancel();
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
              // Circular Progress Gauge
              SizedBox(
                width: 200,
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Animated gauge
                    CustomPaint(
                      size: const Size(200, 200),
                      painter: _CircularGaugePainter(
                        progress: _progress,
                        trackColor: AppColors.slate100,
                        progressColor: AppColors.primaryBlue,
                      ),
                    ),
                    // Icon with rotation
                    RotationTransition(
                      turns: _rotationController,
                      child: const Icon(
                        Icons.psychology,
                        size: 64,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Countdown
              Text(
                '${_countdown > 0 ? _countdown : 0} seconds',
                style: AppTextStyles.heading3
                    .copyWith(color: AppColors.primaryBlue),
              ),

              const SizedBox(height: AppSpacing.spacing4),

              // Rotating status message
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _statusMessages[_currentStatusIndex],
                  key: ValueKey<int>(_currentStatusIndex),
                  style: AppTextStyles.bodyLarge
                      .copyWith(fontWeight: AppTextStyles.semibold),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: AppSpacing.spacing2),

              // Subtext
              Text(
                'Our AI is carefully analyzing your resume...',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.slate500),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Linear Progress Bar
              SizedBox(
                width: 300,
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                      child: LinearProgressIndicator(
                        value: _progress,
                        minHeight: 8,
                        backgroundColor: AppColors.slate100,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.primaryBlue),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.spacing2),
                    Text(
                      '${(_progress * 100).toInt()}% complete',
                      style: AppTextStyles.caption
                          .copyWith(color: AppColors.slate500),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom painter for circular progress gauge
class _CircularGaugePainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color progressColor;

  _CircularGaugePainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Draw track
    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    // Draw progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = progress * 2 * pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // Start at top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CircularGaugePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
