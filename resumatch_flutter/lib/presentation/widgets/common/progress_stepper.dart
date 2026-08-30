import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

/// Step data for progress stepper
class StepData {
  final String label;
  final bool isCompleted;
  final bool isActive;

  const StepData({
    required this.label,
    this.isCompleted = false,
    this.isActive = false,
  });
}

/// Progress stepper widget showing step-by-step progress
class ProgressStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final bool showConnectorLines;
  final List<String>? stepLabels;

  const ProgressStepper({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.showConnectorLines = false,
    this.stepLabels,
  });

  @override
  Widget build(BuildContext context) {
    if (showConnectorLines) {
      return _buildAdvancedStepper();
    } else {
      return _buildSimpleStepper();
    }
  }

  /// Simple stepper without connector lines
  Widget _buildSimpleStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing4,
        vertical: AppSpacing.spacing3,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step $currentStep of $totalSteps',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: AppTextStyles.semibold,
              color: AppColors.slate600,
            ),
          ),
          const SizedBox(height: AppSpacing.spacing2),
          Row(
            children: List.generate(
              totalSteps,
              (index) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < totalSteps - 1 ? AppSpacing.spacing2 : 0,
                  ),
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                       color: index < currentStep - 1
                          ? AppColors.primaryBlue
                          : AppColors.slate200,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Advanced stepper with connector lines
  Widget _buildAdvancedStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing6,
        vertical: AppSpacing.spacing4,
      ),
      child: Row(
        children: List.generate(
          totalSteps,
          (index) {
            final isCompleted = index < currentStep - 1;
            final isActive = index == currentStep - 1;
            final label = stepLabels != null && index < stepLabels!.length
                ? stepLabels![index]
                : 'Step ${index + 1}';

            return Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        // Step circle
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isCompleted || isActive
                                ? AppColors.primaryBlue
                                : AppColors.slate200,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isActive
                                  ? AppColors.primaryBlue
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: isCompleted
                                ? const Icon(
                                    Icons.check,
                                    color: AppColors.backgroundWhite,
                                    size: 16,
                                  )
                                : Text(
                                    '${index + 1}',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: AppTextStyles.bold,
                                      color: isActive
                                          ? AppColors.backgroundWhite
                                          : AppColors.slate500,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.spacing2),
                        // Step label
                        Text(
                          label,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isActive
                                ? AppTextStyles.semibold
                                : AppTextStyles.medium,
                            color: isActive
                                ? AppColors.slate900
                                : AppColors.slate500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Connector line
                  if (index < totalSteps - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        margin: const EdgeInsets.only(
                          bottom: AppSpacing.spacing6,
                        ),
                        color: isCompleted
                            ? AppColors.primaryBlue
                            : AppColors.slate200,
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
