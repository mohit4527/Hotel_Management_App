import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/premium_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Settings'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // ─── Appearance ────────────────────────────────────────────────────
          _SectionLabel('Appearance'),
          const SizedBox(height: 8),
          PremiumCard(
            child: Column(
              children: [
                _ToggleTile(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  subtitle: 'Switch to dark theme',
                  value: themeProvider.isDarkMode,
                  onChanged: (v) => themeProvider.setThemeMode(
                      v ? ThemeMode.dark : ThemeMode.light),
                ),
                const Divider(height: 1, indent: 52),
                _ToggleTile(
                  icon: Icons.text_fields_rounded,
                  title: 'Large Text',
                  subtitle: 'Increase font size',
                  value: false,
                  onChanged: (_) {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ─── Notifications ─────────────────────────────────────────────────
          _SectionLabel('Notifications'),
          const SizedBox(height: 8),
          PremiumCard(
            child: Column(
              children: [
                _ToggleTile(
                  icon: Icons.notifications_outlined,
                  title: 'Push Notifications',
                  subtitle: 'Receive app notifications',
                  value: true,
                  onChanged: (_) {},
                ),
                const Divider(height: 1, indent: 52),
                _ToggleTile(
                  icon: Icons.email_outlined,
                  title: 'Email Alerts',
                  subtitle: 'Receive email updates',
                  value: true,
                  onChanged: (_) {},
                ),
                const Divider(height: 1, indent: 52),
                _ToggleTile(
                  icon: Icons.sms_outlined,
                  title: 'SMS Alerts',
                  subtitle: 'Receive SMS reminders',
                  value: false,
                  onChanged: (_) {},
                ),
                const Divider(height: 1, indent: 52),
                _ToggleTile(
                  icon: Icons.payment_outlined,
                  title: 'Rent Reminders',
                  subtitle: 'Get notified before due date',
                  value: true,
                  onChanged: (_) {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ─── Privacy ───────────────────────────────────────────────────────
          _SectionLabel('Privacy & Security'),
          const SizedBox(height: 8),
          PremiumCard(
            child: Column(
              children: [
                _ToggleTile(
                  icon: Icons.fingerprint_rounded,
                  title: 'Biometric Login',
                  subtitle: 'Use fingerprint to login',
                  value: false,
                  onChanged: (_) {},
                ),
                const Divider(height: 1, indent: 52),
                _ToggleTile(
                  icon: Icons.location_on_outlined,
                  title: 'Location Access',
                  subtitle: 'Allow location for nearby search',
                  value: true,
                  onChanged: (_) {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ─── Language ──────────────────────────────────────────────────────
          _SectionLabel('Language & Region'),
          const SizedBox(height: 8),
          PremiumCard(
            child: Column(
              children: [
                _NavTile(
                  icon: Icons.language_rounded,
                  title: 'Language',
                  value: 'English',
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 52),
                _NavTile(
                  icon: Icons.currency_rupee_rounded,
                  title: 'Currency',
                  value: 'INR (₹)',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ─── Data ──────────────────────────────────────────────────────────
          _SectionLabel('Data & Storage'),
          const SizedBox(height: 8),
          PremiumCard(
            child: Column(
              children: [
                _NavTile(
                  icon: Icons.storage_outlined,
                  title: 'Clear Cache',
                  value: '12.4 MB',
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 52),
                _NavTile(
                  icon: Icons.download_outlined,
                  title: 'Download Quality',
                  value: 'High',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ─── About ─────────────────────────────────────────────────────────
          _SectionLabel('About'),
          const SizedBox(height: 8),
          PremiumCard(
            child: Column(
              children: [
                _NavTile(
                  icon: Icons.info_outline_rounded,
                  title: 'App Version',
                  value: '1.0.0',
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 52),
                _NavTile(
                  icon: Icons.description_outlined,
                  title: 'Terms of Service',
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 52),
                _NavTile(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 52),
                _NavTile(
                  icon: Icons.star_outline_rounded,
                  title: 'Rate the App',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // ─── Version ───────────────────────────────────────────────────────
          Center(
            child: Column(
              children: [
                ShaderMask(
                  shaderCallback: (b) =>
                      AppColors.primaryGradient.createShader(b),
                  child: Text(
                    'StayAI',
                    style: AppTextStyles.headlineMedium
                        .copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Stay Smart, Live Better',
                  style: AppTextStyles.bodySmall
                      .copyWith(color: AppColors.lightTextSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  'v1.0.0 • Build 1',
                  style: AppTextStyles.caption
                      .copyWith(color: AppColors.lightTextHint),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AppTextStyles.labelLarge
          .copyWith(color: AppColors.lightTextSecondary),
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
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
      subtitle: Text(subtitle, style: AppTextStyles.caption),
      trailing: Switch(value: value, onChanged: onChanged),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;

  const _NavTile({
    required this.icon,
    required this.title,
    this.value,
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
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Text(value!,
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.lightTextSecondary)),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward_ios_rounded,
              size: 14, color: AppColors.lightTextHint),
        ],
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}
