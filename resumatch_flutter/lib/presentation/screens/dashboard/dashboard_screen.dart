import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../providers/optimization_provider.dart';
import '../../widgets/common/custom_card.dart';
import '../../widgets/common/badge_chip.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final screenWidth = MediaQuery.of(context).size.width;
    print(
        'Dashboard: isMobile=$isMobile, screenWidth=$screenWidth'); // Debug log

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.auto_awesome,
                color: AppColors.primaryBlue, size: AppSpacing.iconLg),
            SizedBox(width: AppSpacing.spacing2),
            Text('ResuMatch AI'),
          ],
        ),
        actions: [
          if (!isMobile) ...[
            TextButton(onPressed: () {}, child: const Text('Home')),
            TextButton(
              onPressed: () {},
              child:
                  Text('History', style: TextStyle(color: AppColors.slate500)),
            ),
            TextButton(
              onPressed: () {},
              child:
                  Text('Profile', style: TextStyle(color: AppColors.slate500)),
            ),
          ],
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.spacing4),

              // Welcome Section
              Text('Hello, Alex!', style: AppTextStyles.heading1),
              const SizedBox(height: AppSpacing.spacing1),
              Text(
                'Ready to land your dream job today?',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.slate500),
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // CTA Banner
              CustomCard(
                onTap: () {},
                color: AppColors.primaryBlue,
                padding: const EdgeInsets.all(AppSpacing.spacing6),
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Icon(Icons.psychology,
                          size: 140, color: Colors.white.withOpacity(0.1)),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Maximize Your Chances',
                          style: AppTextStyles.heading3
                              .copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.spacing4),
                        Text(
                          'Our AI analyzes job descriptions against your resume to find keyword gaps and scoring improvements instantly.',
                          style: AppTextStyles.bodyMedium
                              .copyWith(color: AppColors.blue100),
                        ),
                        const SizedBox(height: AppSpacing.spacing4),
                        ElevatedButton.icon(
                          onPressed: () => context.go('/step-job-post'),
                          icon: const Icon(Icons.add),
                          label: const Text('+ New Optimization'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primaryBlue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Recent Optimizations Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Recent Optimizations',
                      style: AppTextStyles.heading4),
                  TextButton(onPressed: () {}, child: const Text('View All')),
                ],
              ),

              const SizedBox(height: AppSpacing.spacing4),

              // Optimization Items Grid
              Consumer<OptimizationProvider>(
                builder: (context, provider, _) {
                  final items = provider.items.take(3).toList();
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:
                          ResponsiveHelper.getGridCrossAxisCount(context),
                      crossAxisSpacing: AppSpacing.spacing4,
                      mainAxisSpacing: AppSpacing.spacing4,
                      childAspectRatio: 2.5,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return CustomCard(
                        onTap: () {},
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.slate50,
                                    borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusLg),
                                    border:
                                        Border.all(color: AppColors.slate100),
                                  ),
                                  child: item.logo.isNotEmpty
                                      ? CachedNetworkImage(
                                          imageUrl: item.logo,
                                          width: 32,
                                          height: 32,
                                          errorWidget: (_, __, ___) =>
                                              const Icon(Icons.domain,
                                                  size: 24),
                                        )
                                      : const Icon(Icons.domain, size: 24),
                                ),
                                const SizedBox(width: AppSpacing.spacing3),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item.role,
                                          style: AppTextStyles.bodyMedium
                                              .copyWith(
                                                  fontWeight:
                                                      AppTextStyles.bold)),
                                      Text(item.company,
                                          style: AppTextStyles.bodySmall
                                              .copyWith(
                                                  color: AppColors.slate500)),
                                    ],
                                  ),
                                ),
                                BadgeChip.success(
                                    label: '${item.matchScore}% match'),
                              ],
                            ),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today,
                                        size: AppSpacing.iconSm,
                                        color: AppColors.slate400),
                                    const SizedBox(width: AppSpacing.spacing1),
                                    Text(item.date,
                                        style: AppTextStyles.caption),
                                  ],
                                ),
                                const Icon(Icons.chevron_right,
                                    color: AppColors.slate400),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: AppSpacing.spacing8),

              // Pro Tip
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
                            'Adding \'Collaborative Leadership\' could boost your Google match by 5%.',
                            style: AppTextStyles.bodySmall
                                .copyWith(color: AppColors.slate600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: (isMobile ||
              MediaQuery.of(context).size.width < 1024)
          ? BottomNavigationBar(
              currentIndex: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.primaryBlue,
              unselectedItemColor: AppColors.slate400,
              onTap: (index) {
                print('========================================');
                print('Bottom nav tapped on Dashboard: index=$index');
                print('Screen width: ${MediaQuery.of(context).size.width}');
                print('========================================');
                switch (index) {
                  case 0:
                    print('Case 0: Already on Dashboard');
                    // Already on Dashboard
                    break;
                  case 1:
                    print(
                        'Case 1: Navigating to History via context.go("/history")');
                    context.go('/history');
                    print('After context.go("/history")');
                    break;
                  case 2:
                    print(
                        'Case 2: Navigating to Profile via context.go("/profile")');
                    context.go('/profile');
                    print('After context.go("/profile")');
                    break;
                }
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.history), label: 'History'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: 'Profile'),
              ],
            )
          : null,
    );
  }
}
