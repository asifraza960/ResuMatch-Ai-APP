import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../providers/optimization_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_card.dart';
import '../../widgets/common/badge_chip.dart';

class AnalysisCompleteScreen extends StatefulWidget {
  const AnalysisCompleteScreen({super.key});

  @override
  State<AnalysisCompleteScreen> createState() => _AnalysisCompleteScreenState();
}

class _AnalysisCompleteScreenState extends State<AnalysisCompleteScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _scoreAnimationController;
  late Animation<double> _scoreAnimation;
  int _selectedTab = 0;
  double _zoomLevel = 1.0;

  @override
  void initState() {
    super.initState();
    _scoreAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    final analysis = context.read<OptimizationProvider>().currentAnalysis;
    final targetScore = (analysis?.matchScore ?? 87).toDouble();

    _scoreAnimation =
        Tween<double>(begin: 0, end: targetScore / 100).animate(CurvedAnimation(
      parent: _scoreAnimationController,
      curve: Curves.easeOut,
    ));

    _scoreAnimationController.forward();
  }

  @override
  void dispose() {
    _scoreAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final analysis = context.watch<OptimizationProvider>().currentAnalysis;

    if (analysis == null) {
      return Scaffold(
        appBar: const CustomAppBar(title: 'Analysis Complete'),
        body: const Center(child: Text('No analysis data available')),
      );
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Analysis Complete',
        showBackButton: true,
        onBackPressed: () => context.pushReplacement('/dashboard'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context)),
        child: isMobile
            ? _buildMobileLayout(analysis)
            : _buildDesktopLayout(analysis),
      ),
    );
  }

  Widget _buildMobileLayout(analysis) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildScoreCard(analysis),
        const SizedBox(height: AppSpacing.spacing6),
        _buildActionsCard(analysis),
        const SizedBox(height: AppSpacing.spacing6),
        _buildPreviewCard(),
      ],
    );
  }

  Widget _buildDesktopLayout(analysis) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Column(
            children: [
              _buildScoreCard(analysis),
              const SizedBox(height: AppSpacing.spacing6),
              _buildActionsCard(analysis),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.spacing6),
        Expanded(
          flex: 1,
          child: _buildPreviewCard(),
        ),
      ],
    );
  }

  Widget _buildScoreCard(analysis) {
    return CustomCard(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.spacing4),
          AnimatedBuilder(
            animation: _scoreAnimation,
            builder: (context, child) {
              return SizedBox(
                width: 200,
                height: 200,
                child: CustomPaint(
                  painter: _ScoreGaugePainter(
                    progress: _scoreAnimation.value,
                    score: analysis.matchScore,
                    trackColor: AppColors.slate100,
                    progressColor: AppColors.emerald500,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${(_scoreAnimation.value * analysis.matchScore).toInt()}%',
                          style: AppTextStyles.heading1.copyWith(
                            fontSize: 48,
                            color: AppColors.emerald600,
                          ),
                        ),
                        Text(
                          'Match Score',
                          style: AppTextStyles.bodyMedium
                              .copyWith(color: AppColors.slate500),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.spacing4),
          Text(
            analysis.feedback,
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.spacing6),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Key Skills Added',
              style: AppTextStyles.bodyLarge
                  .copyWith(fontWeight: AppTextStyles.bold),
            ),
          ),
          const SizedBox(height: AppSpacing.spacing3),
          Wrap(
            spacing: AppSpacing.spacing2,
            runSpacing: AppSpacing.spacing2,
            children: analysis.keySkillsAdded
                .map((skill) => BadgeChip.primary(label: skill))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsCard(analysis) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomButton(
            onPressed: () {},
            text: 'Download ATS PDF',
            icon: const Icon(Icons.download),
            size: ButtonSize.large,
            isFullWidth: true,
          ),
          const SizedBox(height: AppSpacing.spacing3),
          CustomButton(
            onPressed: () {},
            text: 'Download Styled PDF',
            icon: const Icon(Icons.description),
            variant: ButtonVariant.outlined,
            size: ButtonSize.large,
            isFullWidth: true,
          ),
          const SizedBox(height: AppSpacing.spacing4),
          Center(
            child: TextButton.icon(
              onPressed: () {
                context.push('/comparison-view');
              },
              icon: const Icon(Icons.edit, size: 20),
              label: const Text('Edit Manually'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Resume Preview',
                  style: AppTextStyles.bodyLarge
                      .copyWith(fontWeight: AppTextStyles.bold),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () {
                      setState(() {
                        _zoomLevel = (_zoomLevel - 0.1).clamp(0.7, 1.3);
                      });
                    },
                  ),
                  Text('${(_zoomLevel * 100).toInt()}%'),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      setState(() {
                        _zoomLevel = (_zoomLevel + 0.1).clamp(0.7, 1.3);
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spacing4),
          Container(
            decoration: BoxDecoration(
              color: AppColors.slate50,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTab = 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.spacing3,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedTab == 0
                            ? AppColors.backgroundWhite
                            : Colors.transparent,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Text(
                        'ATS-Friendly',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: _selectedTab == 0
                              ? AppTextStyles.semibold
                              : AppTextStyles.medium,
                          color: _selectedTab == 0
                              ? AppColors.slate900
                              : AppColors.slate500,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTab = 1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.spacing3,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedTab == 1
                            ? AppColors.backgroundWhite
                            : Colors.transparent,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Text(
                        'Original Style',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: _selectedTab == 1
                              ? AppTextStyles.semibold
                              : AppTextStyles.medium,
                          color: _selectedTab == 1
                              ? AppColors.slate900
                              : AppColors.slate500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.spacing4),
          Transform.scale(
            scale: _zoomLevel,
            child: Container(
              height: 500,
              padding: const EdgeInsets.all(AppSpacing.spacing4),
              decoration: BoxDecoration(
                color: AppColors.backgroundWhite,
                border: Border.all(color: AppColors.slate200),
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: _selectedTab == 0
                  ? _buildATSPreview()
                  : _buildOriginalPreview(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildATSPreview() {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alex Chen',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Senior Software Engineer', style: TextStyle(fontSize: 14)),
          SizedBox(height: 16),
          Text('EXPERIENCE', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('• Led team of 5 engineers in React development'),
          Text('• Implemented Node.js microservices architecture'),
          Text('• Achieved 99.9% uptime through monitoring'),
        ],
      ),
    );
  }

  Widget _buildOriginalPreview() {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alex Chen',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Software Engineer', style: TextStyle(fontSize: 14)),
          SizedBox(height: 16),
          Text('EXPERIENCE', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('• Managed engineering team'),
          Text('• Built backend services'),
          Text('• Maintained system reliability'),
        ],
      ),
    );
  }
}

class _ScoreGaugePainter extends CustomPainter {
  final double progress;
  final int score;
  final Color trackColor;
  final Color progressColor;

  _ScoreGaugePainter({
    required this.progress,
    required this.score,
    required this.trackColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 15;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = progress * 2 * pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_ScoreGaugePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
