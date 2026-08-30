import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/toast_overlay.dart';

class ComparisonViewScreen extends StatefulWidget {
  const ComparisonViewScreen({super.key});

  @override
  State<ComparisonViewScreen> createState() => _ComparisonViewScreenState();
}

class _ComparisonViewScreenState extends State<ComparisonViewScreen> {
  final ScrollController _scrollController1 = ScrollController();
  final ScrollController _scrollController2 = ScrollController();

  final List<BulletPoint> _bulletPoints = [
    BulletPoint(
      original: 'Managed engineering team',
      optimized:
          'Led cross-functional team of 5 engineers in agile development',
      highlight: 'Led cross-functional',
    ),
    BulletPoint(
      original: 'Built backend services',
      optimized:
          'Architected and deployed microservices using Node.js and Docker',
      highlight: 'microservices using Node.js',
    ),
    BulletPoint(
      original: 'Maintained system reliability',
      optimized:
          'Achieved 99.9% uptime through monitoring and automated alerts',
      highlight: '99.9% uptime',
    ),
  ];

  bool _scrolling1 = false;
  bool _scrolling2 = false;

  @override
  void initState() {
    super.initState();
    _scrollController1.addListener(() {
      if (_scrolling2) return;
      _scrolling1 = true;
      if (_scrollController2.hasClients) {
        _scrollController2.jumpTo(_scrollController1.offset);
      }
      _scrolling1 = false;
    });
    _scrollController2.addListener(() {
      if (_scrolling1) return;
      _scrolling2 = true;
      if (_scrollController1.hasClients) {
        _scrollController1.jumpTo(_scrollController2.offset);
      }
      _scrolling2 = false;
    });
  }

  @override
  void dispose() {
    _scrollController1.dispose();
    _scrollController2.dispose();
    super.dispose();
  }

  void _resetChanges() {
    setState(() {
      for (var bullet in _bulletPoints) {
        bullet.isEdited = false;
      }
    });
    ToastOverlay.showInfo(context, 'Changes reset to AI recommendations');
  }

  void _approveAndProceed() {
    ToastOverlay.showSuccess(
        context, 'Optimization successfully saved to history!');
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      context.pushReplacement('/dashboard');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Compare & Edit',
        showBackButton: true,
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.spacing3,
              vertical: AppSpacing.spacing2,
            ),
            decoration: BoxDecoration(
              color: AppColors.emerald50,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: const Text(
              'AI Score: 94/100',
              style: TextStyle(
                color: AppColors.emerald700,
                fontWeight: AppTextStyles.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _buildColumn(
                    title: 'Original Resume',
                    controller: _scrollController1,
                    isOriginal: true,
                  ),
                ),
                Container(width: 1, color: AppColors.slate200),
                Expanded(
                  child: _buildColumn(
                    title: 'AI Optimized',
                    controller: _scrollController2,
                    isOriginal: false,
                  ),
                ),
              ],
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildColumn({
    required String title,
    required ScrollController controller,
    required bool isOriginal,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.spacing4),
          decoration: const BoxDecoration(
            color: AppColors.slate50,
            border: Border(bottom: BorderSide(color: AppColors.slate200)),
          ),
          child: Text(
            title,
            style: AppTextStyles.bodyLarge
                .copyWith(fontWeight: AppTextStyles.bold),
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: controller,
            padding: const EdgeInsets.all(AppSpacing.spacing4),
            itemCount: _bulletPoints.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.spacing4),
                  child: Text(
                    'Senior Software Engineer at TechCorp',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: AppTextStyles.bold,
                      color: AppColors.slate700,
                    ),
                  ),
                );
              }
              return _buildBulletItem(_bulletPoints[index - 1], isOriginal);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBulletItem(BulletPoint bullet, bool isOriginal) {
    final text = isOriginal ? bullet.original : bullet.optimized;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.spacing3),
      padding: const EdgeInsets.all(AppSpacing.spacing3),
      decoration: BoxDecoration(
        color: !isOriginal && !bullet.isEdited
            ? AppColors.emerald50.withValues(alpha: 0.3)
            : AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.slate200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(
            child: bullet.isEditing
                ? TextField(
                    controller: TextEditingController(text: text),
                    maxLines: null,
                    autofocus: true,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    onSubmitted: (value) {
                      setState(() {
                        if (isOriginal) {
                          bullet.original = value;
                        } else {
                          bullet.optimized = value;
                        }
                        bullet.isEditing = false;
                        bullet.isEdited = true;
                      });
                      ToastOverlay.showSuccess(
                          context, 'Bullet point modified successfully!');
                    },
                  )
                : _buildHighlightedText(
                    text, !isOriginal ? bullet.highlight : null),
          ),
          if (!bullet.isEditing)
            IconButton(
              icon: const Icon(Icons.edit, size: 16),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: () {
                setState(() {
                  bullet.isEditing = true;
                });
              },
            ),
        ],
      ),
    );
  }

  Widget _buildHighlightedText(String text, String? highlight) {
    if (highlight == null || !text.contains(highlight)) {
      return Text(text, style: AppTextStyles.bodyMedium);
    }

    final parts = text.split(highlight);
    return RichText(
      text: TextSpan(
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.slate900),
        children: [
          TextSpan(text: parts[0]),
          TextSpan(
            text: highlight,
            style: const TextStyle(
              backgroundColor: AppColors.emerald100,
              fontWeight: AppTextStyles.semibold,
            ),
          ),
          if (parts.length > 1) TextSpan(text: parts[1]),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.spacing4),
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        border: Border(top: BorderSide(color: AppColors.slate200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              onPressed: _resetChanges,
              text: 'Reset Changes',
              variant: ButtonVariant.outlined,
              size: ButtonSize.large,
            ),
          ),
          const SizedBox(width: AppSpacing.spacing4),
          Expanded(
            child: CustomButton(
              onPressed: _approveAndProceed,
              text: 'Approve and Proceed',
              icon: const Icon(Icons.check),
              size: ButtonSize.large,
            ),
          ),
        ],
      ),
    );
  }
}

class BulletPoint {
  String original;
  String optimized;
  String highlight;
  bool isEditing;
  bool isEdited;

  BulletPoint({
    required this.original,
    required this.optimized,
    required this.highlight,
    this.isEditing = false,
    this.isEdited = false,
  });
}
