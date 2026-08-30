import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_animations.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../data/services/pdf_service.dart';
import '../../providers/optimization_provider.dart';
import '../../providers/wizard_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_card.dart';
import '../../widgets/common/badge_chip.dart';
import '../../widgets/animations/animated_counter.dart';
import '../../widgets/animations/animated_circular_progress.dart';
import '../../widgets/animations/staggered_list_animation.dart';

class AnalysisCompleteScreen extends StatefulWidget {
  const AnalysisCompleteScreen({super.key});

  @override
  State<AnalysisCompleteScreen> createState() => _AnalysisCompleteScreenState();
}

class _AnalysisCompleteScreenState extends State<AnalysisCompleteScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _scoreAnimationController;
  int _selectedTab = 0;
  double _zoomLevel = 1.0;
  final PdfService _pdfService = PdfService();
  bool _isDownloading = false;
  bool _animationsStarted = false;

  @override
  void initState() {
    super.initState();
    _scoreAnimationController = AnimationController(
      duration: AppAnimations.extraLongDuration,
      vsync: this,
    );

    // Delay animation start slightly for better entrance effect
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() => _animationsStarted = true);
        _scoreAnimationController.forward();
      }
    });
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

          // Animated Circular Progress with Counter
          Animate(
            effects: const [
              FadeEffect(
                delay: Duration(milliseconds: 100),
                duration: AppAnimations.mediumDuration,
              ),
              ScaleEffect(
                begin: Offset(0.8, 0.8),
                end: Offset(1.0, 1.0),
                delay: Duration(milliseconds: 100),
                duration: AppAnimations.longDuration,
                curve: AppAnimations.emphasizedCurve,
              ),
            ],
          child: AnimatedCircularProgress(
            value: analysis.matchScore / 100,
            size: 220,
            strokeWidth: 16,
            duration: AppAnimations.extraLongDuration,
            animate: _animationsStarted,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedCounter(
                    value: analysis.matchScore,
                    suffix: '%',
                    duration: AppAnimations.extraLongDuration,
                    style: AppTextStyles.heading1.copyWith(
                      fontSize: 52,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Match Score',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.slate600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.spacing6),

          // Feedback Text
          Text(
            analysis.feedback,
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          )
              .animate(delay: 400.ms)
              .fadeIn(duration: AppAnimations.mediumDuration)
              .slideY(begin: 0.2, end: 0),

          const SizedBox(height: AppSpacing.spacing6),

          // Key Skills Added Section
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Key Skills Added',
              style: AppTextStyles.bodyLarge
                  .copyWith(fontWeight: AppTextStyles.bold),
            ),
          )
              .animate(delay: 600.ms)
              .fadeIn(duration: AppAnimations.shortDuration)
              .slideX(begin: -0.1, end: 0),

          const SizedBox(height: AppSpacing.spacing3),

          // Staggered Chip Animations
          Wrap(
            spacing: AppSpacing.spacing2,
            runSpacing: AppSpacing.spacing2,
            children: List.generate(
              analysis.keySkillsAdded.length,
              (index) => StaggeredListAnimation(
                index: index,
                axis: Axis.horizontal,
                delay: Duration(milliseconds: 700 + (index * 60)),
                child: BadgeChip.primary(
                  label: analysis.keySkillsAdded[index],
                ),
              ),
            ),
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
            onPressed: _isDownloading ? null : () => _downloadATSPdf(analysis),
            text: _isDownloading ? 'Downloading...' : 'Download ATS PDF',
            icon: _isDownloading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.download),
            size: ButtonSize.large,
            isFullWidth: true,
          )
              .animate(delay: 800.ms)
              .fadeIn(duration: AppAnimations.mediumDuration)
              .slideY(begin: 0.2, end: 0),
          const SizedBox(height: AppSpacing.spacing3),
          CustomButton(
            onPressed:
                _isDownloading ? null : () => _downloadOriginalPdf(analysis),
            text: _isDownloading ? 'Downloading...' : 'Download Original PDF',
            icon: _isDownloading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.description),
            variant: ButtonVariant.outlined,
            size: ButtonSize.large,
            isFullWidth: true,
          )
              .animate(delay: 950.ms)
              .fadeIn(duration: AppAnimations.mediumDuration)
              .slideY(begin: 0.2, end: 0),
          const SizedBox(height: AppSpacing.spacing4),
          Center(
            child: TextButton.icon(
              onPressed: () {
                context.push('/comparison-view');
              },
              icon: const Icon(Icons.edit, size: 20),
              label: const Text('Edit Manually'),
            ),
          )
              .animate(delay: 1100.ms)
              .fadeIn(duration: AppAnimations.shortDuration),
        ],
      ),
    );
  }

  Future<void> _downloadATSPdf(analysis) async {
    setState(() => _isDownloading = true);

    try {
      final wizardProvider = context.read<WizardProvider>();
      final resumeText = wizardProvider.resumeText;

      // Generate ATS PDF
      final pdfFile = await _pdfService.generateATSResumePdf(
        resumeText: resumeText,
        analysis: analysis,
      );

      // Download and open
      await _pdfService.downloadAndOpenPdf(pdfFile);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ ATS Resume downloaded successfully!'),
            backgroundColor: AppColors.emerald600,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Error: $e'),
            backgroundColor: AppColors.red600,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isDownloading = false);
      }
    }
  }

  Future<void> _downloadOriginalPdf(analysis) async {
    setState(() => _isDownloading = true);

    try {
      final wizardProvider = context.read<WizardProvider>();
      final resumeText = wizardProvider.resumeText;

      // Generate Original PDF
      final pdfFile = await _pdfService.generateOriginalResumePdf(
        resumeText: resumeText,
      );

      // Download and open
      await _pdfService.downloadAndOpenPdf(pdfFile);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Original Resume downloaded successfully!'),
            backgroundColor: AppColors.emerald600,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Error: $e'),
            backgroundColor: AppColors.red600,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isDownloading = false);
      }
    }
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
