import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/custom_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final screenWidth = MediaQuery.of(context).size.width;
    print('Profile: isMobile=$isMobile, screenWidth=$screenWidth'); // Debug log

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Profile',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ResponsiveHelper.getResponsivePadding(context)),
        child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
      ),
      bottomNavigationBar:
          (isMobile || MediaQuery.of(context).size.width < 1024)
              ? BottomNavigationBar(
                  currentIndex: 2,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: AppColors.primaryBlue,
                  unselectedItemColor: AppColors.slate400,
                  onTap: (index) {
                    print('========================================');
                    print('Bottom nav tapped on Profile: index=$index');
                    print('Screen width: ${MediaQuery.of(context).size.width}');
                    print('========================================');
                    switch (index) {
                      case 0:
                        print('Case 0: Navigating to Dashboard');
                        context.go('/dashboard');
                        print('After context.go("/dashboard")');
                        break;
                      case 1:
                        print('Case 1: Navigating to History');
                        context.go('/history');
                        print('After context.go("/history")');
                        break;
                      case 2:
                        print('Case 2: Already on Profile');
                        // Already on Profile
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
                )
              : null,
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildProfileHeader(),
        const SizedBox(height: AppSpacing.spacing6),
        _buildSubscriptionCard(),
        const SizedBox(height: AppSpacing.spacing6),
        _buildTemplatesSection(),
        const SizedBox(height: AppSpacing.spacing6),
        _buildSettingsSection(),
        const SizedBox(height: AppSpacing.spacing6),
        _buildReferCard(),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProfileHeader(),
        const SizedBox(height: AppSpacing.spacing6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  _buildSubscriptionCard(),
                  const SizedBox(height: AppSpacing.spacing6),
                  _buildReferCard(),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.spacing6),
            Expanded(
              child: Column(
                children: [
                  _buildTemplatesSection(),
                  const SizedBox(height: AppSpacing.spacing6),
                  _buildSettingsSection(),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return CustomCard(
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                'AC',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: AppTextStyles.bold,
                  color: AppColors.backgroundWhite,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.spacing4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alex Chen',
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: AppSpacing.spacing1),
                Text(
                  'alex.chen@email.com',
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: AppColors.slate500),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Subscription',
                style: AppTextStyles.bodyLarge
                    .copyWith(fontWeight: AppTextStyles.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.spacing3,
                  vertical: AppSpacing.spacing1,
                ),
                decoration: BoxDecoration(
                  color: AppColors.blue50,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: const Text(
                  'Pro',
                  style: TextStyle(
                    color: AppColors.blue800,
                    fontWeight: AppTextStyles.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.spacing4),
          Text(
            '7 optimizations remaining',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.slate600),
          ),
          const SizedBox(height: AppSpacing.spacing3),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: const LinearProgressIndicator(
              value: 0.7,
              minHeight: 8,
              backgroundColor: AppColors.slate100,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
            ),
          ),
          const SizedBox(height: AppSpacing.spacing4),
          Text(
            'Renews on Feb 20, 2025',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.slate400),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplatesSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resume Templates',
            style: AppTextStyles.bodyLarge
                .copyWith(fontWeight: AppTextStyles.bold),
          ),
          const SizedBox(height: AppSpacing.spacing4),
          _buildTemplateItem('Professional', 'Clean and modern', true),
          _buildTemplateItem('Creative', 'Stand out design', false),
          _buildTemplateItem('Minimal', 'Simple and elegant', false),
        ],
      ),
    );
  }

  Widget _buildTemplateItem(String title, String subtitle, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.spacing2),
      padding: const EdgeInsets.all(AppSpacing.spacing3),
      decoration: BoxDecoration(
        color: isActive ? AppColors.blue50 : AppColors.slate50,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: isActive ? AppColors.primaryBlue : AppColors.slate200,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.description,
            color: isActive ? AppColors.primaryBlue : AppColors.slate600,
          ),
          const SizedBox(width: AppSpacing.spacing3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyMedium
                      .copyWith(fontWeight: AppTextStyles.semibold),
                ),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.slate500),
                ),
              ],
            ),
          ),
          if (isActive)
            const Icon(Icons.check_circle, color: AppColors.primaryBlue),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Settings',
            style: AppTextStyles.bodyLarge
                .copyWith(fontWeight: AppTextStyles.bold),
          ),
          const SizedBox(height: AppSpacing.spacing4),
          _buildSettingsItem(Icons.notifications, 'Notifications'),
          _buildSettingsItem(Icons.language, 'Language'),
          _buildSettingsItem(Icons.security, 'Privacy & Security'),
          _buildSettingsItem(Icons.help, 'Help & Support'),
          _buildSettingsItem(Icons.logout, 'Sign Out', isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title,
      {bool isDestructive = false}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.spacing3),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDestructive ? AppColors.error : AppColors.slate600,
            ),
            const SizedBox(width: AppSpacing.spacing3),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDestructive ? AppColors.error : AppColors.slate900,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.slate400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReferCard() {
    return CustomCard(
      color: AppColors.primaryBlue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.card_giftcard,
            color: AppColors.backgroundWhite,
            size: 32,
          ),
          const SizedBox(height: AppSpacing.spacing3),
          Text(
            'Refer a Friend',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: AppTextStyles.bold,
              color: AppColors.backgroundWhite,
            ),
          ),
          const SizedBox(height: AppSpacing.spacing2),
          Text(
            'Get 3 free optimizations for each friend who signs up',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.blue100),
          ),
          const SizedBox(height: AppSpacing.spacing4),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.share),
            label: const Text('Share Link'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.backgroundWhite,
              foregroundColor: AppColors.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}
