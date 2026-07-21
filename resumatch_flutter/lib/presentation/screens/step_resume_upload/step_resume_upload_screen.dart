import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../providers/wizard_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_card.dart';
import '../../widgets/common/progress_stepper.dart';
import '../../widgets/common/badge_chip.dart';

class StepResumeUploadScreen extends StatefulWidget {
  const StepResumeUploadScreen({super.key});

  @override
  State<StepResumeUploadScreen> createState() => _StepResumeUploadScreenState();
}

class _StepResumeUploadScreenState extends State<StepResumeUploadScreen> {
  final _textController = TextEditingController();
  String? _selectedFileName;
  bool _showTextEditor = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx', 'doc'],
      );

      if (result != null) {
        setState(() {
          _selectedFileName = result.files.single.name;
        });
      }
    } catch (e) {
      // Handle error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error picking file: $e')),
        );
      }
    }
  }

  void _removeFile() {
    setState(() {
      _selectedFileName = null;
    });
  }

  bool get _canContinue =>
      _selectedFileName != null ||
      (_showTextEditor && _textController.text.trim().isNotEmpty);

  void _handleContinue() {
    if (!_canContinue) return;

    final provider = context.read<WizardProvider>();
    provider.updateResume(
      _selectedFileName ?? _textController.text,
    );

    // Navigate to Processing screen
    context.push('/processing');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'New Optimization',
        showBackButton: true,
        onBackPressed: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.spacing6),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Advanced Progress Stepper
              const ProgressStepper(
                currentStep: 2,
                totalSteps: 3,
                showConnectorLines: true,
                stepLabels: ['Job Post', 'Resume Upload', 'Analysis'],
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Title
              const Text(
                'Upload Your Resume',
                style: AppTextStyles.heading2,
              ),
              const SizedBox(height: AppSpacing.spacing2),
              Text(
                'Upload your resume file or paste the text directly.',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.slate500),
              ),

              const SizedBox(height: AppSpacing.spacing6),

              // File Drop Zone
              if (!_showTextEditor) ...[
                _buildFileDropZone(),
                const SizedBox(height: AppSpacing.spacing4),
              ],

              // File Preview Card
              if (_selectedFileName != null) ...[
                _buildFilePreviewCard(),
                const SizedBox(height: AppSpacing.spacing4),
              ],

              // Text Editor Toggle
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _showTextEditor = !_showTextEditor;
                    if (_showTextEditor) {
                      _selectedFileName = null;
                    }
                  });
                },
                icon: Icon(
                  _showTextEditor ? Icons.upload_file : Icons.edit_document,
                  size: 20,
                ),
                label: Text(
                  _showTextEditor
                      ? 'Switch to File Upload'
                      : 'Paste Resume Text Instead',
                ),
              ),

              const SizedBox(height: AppSpacing.spacing4),

              // Plain Text Editor
              if (_showTextEditor) ...[
                TextField(
                  controller: _textController,
                  maxLines: 12,
                  decoration: InputDecoration(
                    hintText:
                        'Paste your resume text here...\n\nName\nEmail | Phone\nSummary...',
                    hintStyle: TextStyle(color: AppColors.slate400),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: AppSpacing.spacing4),
              ],

              // Feature Badges
              const Wrap(
                spacing: AppSpacing.spacing2,
                runSpacing: AppSpacing.spacing2,
                children: [
                  BadgeChip(
                    label: 'PDF, DOCX supported',
                    color: AppColors.blue100,
                    textColor: AppColors.blue800,
                  ),
                  BadgeChip(
                    label: 'Secure & Private',
                    color: AppColors.emerald100,
                    textColor: AppColors.emerald100,
                  ),
                  BadgeChip(
                    label: 'Instant Analysis',
                    color: AppColors.amber600,
                    textColor: AppColors.amber600,
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.spacing6),

              // AI Pro Tip
              CustomCard(
                color: AppColors.blue50.withOpacity(0.3),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.spacing2),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                      child: const Icon(Icons.lightbulb,
                          color: Colors.white, size: AppSpacing.iconMd),
                    ),
                    const SizedBox(width: AppSpacing.spacing4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('AI Pro Tip',
                              style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: AppTextStyles.bold,
                                  color: AppColors.blue800)),
                          const SizedBox(height: AppSpacing.spacing1),
                          Text(
                            'PDF format preserves formatting better than DOCX for ATS systems.',
                            style: AppTextStyles.bodySmall
                                .copyWith(color: AppColors.slate600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Continue Button
              CustomButton(
                onPressed: _canContinue ? _handleContinue : null,
                text: 'Continue to Analysis',
                icon: const Icon(Icons.analytics),
                size: ButtonSize.large,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFileDropZone() {
    return GestureDetector(
      onTap: _pickFile,
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          color: AppColors.slate50,
          borderRadius: BorderRadius.circular(AppSpacing.radius2xl),
          border: Border.all(
            color: AppColors.slate300,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.spacing4),
              decoration: BoxDecoration(
                color: AppColors.blue50,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.cloud_upload,
                size: 48,
                color: AppColors.primaryBlue,
              ),
            ),
            const SizedBox(height: AppSpacing.spacing4),
            Text(
              'Drop your resume here',
              style: AppTextStyles.bodyLarge
                  .copyWith(fontWeight: AppTextStyles.bold),
            ),
            const SizedBox(height: AppSpacing.spacing2),
            Text(
              'or click to browse files',
              style:
                  AppTextStyles.bodyMedium.copyWith(color: AppColors.slate500),
            ),
            const SizedBox(height: AppSpacing.spacing4),
            Text(
              'Supports PDF, DOCX (Max 5MB)',
              style: AppTextStyles.caption.copyWith(color: AppColors.slate400),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilePreviewCard() {
    return CustomCard(
      color: AppColors.emerald50,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.spacing3),
            decoration: BoxDecoration(
              color: AppColors.emerald100,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: const Icon(
              Icons.description,
              color: AppColors.emerald700,
              size: 32,
            ),
          ),
          const SizedBox(width: AppSpacing.spacing4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedFileName!,
                  style: AppTextStyles.bodyMedium
                      .copyWith(fontWeight: AppTextStyles.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.spacing1),
                Row(
                  children: [
                    const Icon(Icons.check_circle,
                        color: AppColors.emerald600, size: 16),
                    const SizedBox(width: AppSpacing.spacing1),
                    Text(
                      'Ready to analyze',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.emerald700),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            color: AppColors.slate600,
            onPressed: _removeFile,
          ),
        ],
      ),
    );
  }
}
