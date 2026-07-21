import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../providers/optimization_provider.dart';
import '../../widgets/common/custom_card.dart';
import '../../widgets/common/badge_chip.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    print('History: screenWidth=$screenWidth'); // Debug log

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // Filter functionality
            },
          ),
        ],
      ),
      body: Consumer<OptimizationProvider>(
        builder: (context, provider, _) {
          final items = provider.items;

          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.history,
                    size: 80,
                    color: AppColors.slate300,
                  ),
                  const SizedBox(height: AppSpacing.spacing4),
                  const Text(
                    'No optimization history yet',
                    style: AppTextStyles.heading4,
                  ),
                  const SizedBox(height: AppSpacing.spacing2),
                  Text(
                    'Start your first optimization to see it here',
                    style: AppTextStyles.bodyMedium
                        .copyWith(color: AppColors.slate500),
                  ),
                  const SizedBox(height: AppSpacing.spacing6),
                  ElevatedButton.icon(
                    onPressed: () => context.go('/step-job-post'),
                    icon: const Icon(Icons.add),
                    label: const Text('New Optimization'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.spacing4),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.spacing3),
                child: CustomCard(
                  onTap: () {
                    // Navigate to detail view
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.slate50,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          border: Border.all(color: AppColors.slate100),
                        ),
                        child: const Icon(Icons.domain, size: 28),
                      ),
                      const SizedBox(width: AppSpacing.spacing4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.role,
                              style: AppTextStyles.bodyLarge.copyWith(
                                fontWeight: AppTextStyles.bold,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.spacing1),
                            Text(
                              item.company,
                              style: AppTextStyles.bodyMedium
                                  .copyWith(color: AppColors.slate600),
                            ),
                            const SizedBox(height: AppSpacing.spacing2),
                            Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today,
                                  size: 14,
                                  color: AppColors.slate400,
                                ),
                                const SizedBox(width: AppSpacing.spacing1),
                                Text(
                                  item.date,
                                  style: AppTextStyles.caption
                                      .copyWith(color: AppColors.slate500),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.spacing3),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          BadgeChip.success(
                            label: '${item.matchScore}% match',
                          ),
                          const SizedBox(height: AppSpacing.spacing2),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.slate400,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.slate400,
        onTap: (index) {
          print('========================================');
          print('Bottom nav tapped on History: index=$index');
          print('Screen width: ${MediaQuery.of(context).size.width}');
          print('========================================');
          switch (index) {
            case 0:
              print('Case 0: Navigating to Dashboard');
              context.go('/dashboard');
              print('After context.go("/dashboard")');
              break;
            case 1:
              print('Case 1: Already on History');
              // Already on History
              break;
            case 2:
              print('Case 2: Navigating to Profile');
              context.go('/profile');
              print('After context.go("/profile")');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
