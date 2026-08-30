import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../providers/wizard_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_card.dart';
import '../../widgets/common/progress_stepper.dart';

class StepJobPostScreen extends StatefulWidget {
  const StepJobPostScreen({super.key});

  @override
  State<StepJobPostScreen> createState() => _StepJobPostScreenState();
}

class _StepJobPostScreenState extends State<StepJobPostScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _textController = TextEditingController();
  final _linkedInController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _textController.addListener(_updateCharCount);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _textController.dispose();
    _linkedInController.dispose();
    super.dispose();
  }

  void _updateCharCount() {
    setState(() {});
  }

  int get _charCount => _textController.text.length;
  int get _wordCount => _textController.text.trim().isEmpty
      ? 0
      : _textController.text.trim().split(RegExp(r'\s+')).length;

  bool get _canContinue =>
      (_tabController.index == 0 && _textController.text.trim().isNotEmpty) ||
      (_tabController.index == 1 && _linkedInController.text.trim().isNotEmpty);

  void _handleContinue() {
    if (!_canContinue) return;

    final provider = context.read<WizardProvider>();
    provider.updateJobPost(
      _tabController.index == 0
          ? _textController.text
          : _linkedInController.text,
    );

    // Navigate to Step 2 - Resume Upload
    context.push('/step-resume-upload');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'New Optimization',
        showBackButton: true,
        onBackPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/dashboard');
          }
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.spacing6),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress Stepper
              const ProgressStepper(
                currentStep: 1,
                totalSteps: 3,
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Title
              const Text(
                'Paste the Job Description',
                style: AppTextStyles.heading2,
              ),
              const SizedBox(height: AppSpacing.spacing2),
              Text(
                'We\'ll analyze the keywords and requirements to optimize your resume.',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.slate500),
              ),

              const SizedBox(height: AppSpacing.spacing6),

              // Tab Bar
              Container(
                decoration: BoxDecoration(
                  color: AppColors.slate50,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                padding: const EdgeInsets.all(AppSpacing.spacing1),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: AppColors.backgroundWhite,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: AppColors.slate900,
                  unselectedLabelColor: AppColors.slate500,
                  labelStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: AppTextStyles.semibold,
                  ),
                  tabs: const [
                    Tab(text: 'Paste Text'),
                    Tab(text: 'LinkedIn URL'),
                  ],
                  onTap: (_) => setState(() {}),
                ),
              ),

              const SizedBox(height: AppSpacing.spacing6),

              // Tab View Content
              SizedBox(
                height: 320,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPasteTextTab(),
                    _buildLinkedInTab(),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.spacing6),

              // Info Feature Cards
              Row(
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      icon: Icons.auto_awesome,
                      title: 'Smart Extraction',
                      description: 'AI detects key requirements',
                    ),
                  ),
                  const SizedBox(width: AppSpacing.spacing4),
                  Expanded(
                    child: _buildInfoCard(
                      icon: Icons.lock,
                      title: 'Data Privacy',
                      description: 'Your data never leaves device',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Continue Button
              CustomButton(
                onPressed: _canContinue ? _handleContinue : null,
                text: 'Continue to Resume Upload',
                icon: const Icon(Icons.arrow_forward),
                size: ButtonSize.large,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasteTextTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: TextField(
            controller: _textController,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText:
                  'Paste the job description here...\n\nExample:\n"We are looking for a Senior Software Engineer with 5+ years of experience in React, Node.js..."',
              hintStyle: TextStyle(color: AppColors.slate400),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide: const BorderSide(color: AppColors.slate200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide: const BorderSide(color: AppColors.slate200),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                borderSide:
                    const BorderSide(color: AppColors.primaryBlue, width: 2),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.spacing3),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$_charCount characters · $_wordCount words',
              style: AppTextStyles.caption.copyWith(color: AppColors.slate500),
            ),
            if (_charCount > 0)
              TextButton.icon(
                onPressed: () {
                  _textController.clear();
                  setState(() {});
                },
                icon: const Icon(Icons.clear, size: 16),
                label: const Text('Clear'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.slate600,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spacing2,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildLinkedInTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _linkedInController,
          decoration: InputDecoration(
            hintText: 'https://linkedin.com/jobs/view/...',
            prefixIcon: const Icon(Icons.link),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpacing.spacing4),
        CustomCard(
          color: AppColors.blue50.withValues(alpha: 0.3),
          child: Row(
            children: [
              const Icon(Icons.info_outline,
                  color: AppColors.primaryBlue, size: 20),
              const SizedBox(width: AppSpacing.spacing3),
              Expanded(
                child: Text(
                  'Paste a LinkedIn job posting URL and we\'ll fetch the description automatically.',
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.slate700),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return CustomCard(
      color: AppColors.slate50,
      padding: const EdgeInsets.all(AppSpacing.spacing4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primaryBlue, size: AppSpacing.iconMd),
          const SizedBox(height: AppSpacing.spacing2),
          Text(
            title,
            style: AppTextStyles.bodyMedium
                .copyWith(fontWeight: AppTextStyles.bold),
          ),
          const SizedBox(height: AppSpacing.spacing1),
          Text(
            description,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.slate600),
          ),
        ],
      ),
    );
  }
}
