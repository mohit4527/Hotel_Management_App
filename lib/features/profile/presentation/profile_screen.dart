import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/premium_card.dart';
import '../../../core/utils/helpers.dart';
import '../../auth/provider/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // ─── Header ──────────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
              ),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16,
                bottom: 32,
                left: 20,
                right: 20,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'My Profile',
                        style: AppTextStyles.headlineMedium
                            .copyWith(color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pushNamed(context, '/settings'),
                        icon: const Icon(Icons.settings_outlined,
                            color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Avatar
                  Stack(
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: user?.profileImage != null
                            ? ClipOval(
                                child: Image.network(user!.profileImage!,
                                    fit: BoxFit.cover),
                              )
                            : Center(
                                child: Text(
                                  AppHelpers.getInitials(user?.name ?? 'U'),
                                  style: AppTextStyles.displaySmall
                                      .copyWith(color: Colors.white),
                                ),
                              ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.camera_alt_rounded,
                              size: 16, color: AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user?.name ?? 'User',
                    style: AppTextStyles.headlineSmall
                        .copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? '',
                    style: AppTextStyles.bodySmall
                        .copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          user?.isVerified == true
                              ? Icons.verified_rounded
                              : Icons.pending_rounded,
                          size: 14,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          user?.isVerified == true
                              ? 'Verified Account'
                              : 'Unverified',
                          style: AppTextStyles.labelSmall
                              .copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Stats Row ───────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  _StatItem(label: 'Properties', value: '3'),
                  _divider(),
                  _StatItem(label: 'Bookings', value: '12'),
                  _divider(),
                  _StatItem(label: 'Reviews', value: '8'),
                ],
              ),
            ),
          ),

          // ─── Menu Items ──────────────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _SectionTitle('Account'),
                const SizedBox(height: 8),
                PremiumCard(
                  child: Column(
                    children: [
                      _MenuItem(
                        icon: Icons.person_outline_rounded,
                        title: 'Edit Profile',
                        onTap: () {},
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.verified_user_outlined,
                        title: 'KYC Verification',
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.warningLight,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Pending',
                            style: AppTextStyles.labelSmall
                                .copyWith(color: AppColors.warning),
                          ),
                        ),
                        onTap: () {},
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.lock_outline_rounded,
                        title: 'Change Password',
                        onTap: () {},
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.phone_outlined,
                        title: 'Update Phone',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _SectionTitle('Activity'),
                const SizedBox(height: 8),
                PremiumCard(
                  child: Column(
                    children: [
                      _MenuItem(
                        icon: Icons.bookmark_outline_rounded,
                        title: 'Saved Properties',
                        onTap: () => Navigator.pushNamed(context, '/properties'),
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.history_rounded,
                        title: 'Booking History',
                        onTap: () {},
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.receipt_long_outlined,
                        title: 'Payment History',
                        onTap: () => Navigator.pushNamed(context, '/rent'),
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.star_outline_rounded,
                        title: 'My Reviews',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _SectionTitle('More'),
                const SizedBox(height: 8),
                PremiumCard(
                  child: Column(
                    children: [
                      _MenuItem(
                        icon: Icons.notifications_outlined,
                        title: 'Notifications',
                        onTap: () => Navigator.pushNamed(context, '/notifications'),
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.help_outline_rounded,
                        title: 'Help & Support',
                        onTap: () {},
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        onTap: () {},
                      ),
                      _dividerLine(),
                      _MenuItem(
                        icon: Icons.info_outline_rounded,
                        title: 'About StayAI',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                GradientButton(
                  text: 'Sign Out',
                  gradient: AppColors.errorGradient,
                  icon: const Icon(Icons.logout_rounded,
                      color: Colors.white, size: 18),
                  onPressed: () async {
                    final confirm = await AppHelpers.showConfirmDialog(
                      context,
                      title: 'Sign Out',
                      message: 'Are you sure you want to sign out?',
                      confirmText: 'Sign Out',
                      isDestructive: true,
                    );
                    if (confirm && context.mounted) {
                      await auth.signOut();
                      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
                    }
                  },
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 40,
        color: AppColors.lightDivider,
        margin: const EdgeInsets.symmetric(horizontal: 8),
      );

  Widget _dividerLine() => const Divider(height: 1, indent: 52);
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: AppTextStyles.headlineMedium
                  .copyWith(color: AppColors.primary)),
          const SizedBox(height: 2),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: AppTextStyles.labelLarge
            .copyWith(color: AppColors.lightTextSecondary));
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
      title: Text(title, style: AppTextStyles.titleSmall),
      trailing: trailing ??
          const Icon(Icons.arrow_forward_ios_rounded,
              size: 14, color: AppColors.lightTextHint),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}

