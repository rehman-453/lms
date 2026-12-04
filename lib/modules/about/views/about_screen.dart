import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/about_controller.dart';

class AboutScreen extends GetView<AboutController> {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'About App',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: colors.onSurface,
          ),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: colors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          // App Information Card
          _buildAppHeader(context),

          const SizedBox(height: 25),

          // About Section
          _sectionTitle(context, 'ABOUT'),

          const SizedBox(height: 10),

          _infoCard(
            context,
            'About LMS',
            'LMS is a learning platform designed to help students access courses, watch lessons, attempt quizzes and track their learning progress.',
            Icons.info_outline_rounded,
          ),

          const SizedBox(height: 22),

          // Institute Section
          _sectionTitle(context, 'INSTITUTE'),

          const SizedBox(height: 10),

          _infoCard(
            context,
            controller.instituteName,
            'Official learning platform for students of our institute.',
            Icons.account_balance_outlined,
          ),

          const SizedBox(height: 22),

          // Legal Section
          _sectionTitle(context, 'LEGAL INFORMATION'),

          const SizedBox(height: 10),

          _navigationTile(
            context,
            'Privacy Policy',
            'How your information is handled',
            Icons.privacy_tip_outlined,
            controller.openPrivacyPolicy,
          ),

          const SizedBox(height: 10),

          _navigationTile(
            context,
            'Terms & Conditions',
            'Rules for using this application',
            Icons.description_outlined,
            controller.openTermsConditions,
          ),

          const SizedBox(height: 25),

          // Footer
          Center(
            child: Text(
              'Made for better learning experiences',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 11,
                color: colors.onSurfaceVariant,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Center(
            child: Text(
              '© ${DateTime.now().year} LMS',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 11,
                color: colors.onSurfaceVariant,
              ),
            ),
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // App Header

  Widget _buildAppHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.primary,
            Color.lerp(
                  colors.primary,
                  colors.secondary,
                  theme.brightness == Brightness.dark ? 0.30 : 0.22,
                ) ??
                colors.primary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          // App Icon
          Container(
            height: 85,
            width: 85,
            decoration: BoxDecoration(
              color: colors.onPrimary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: colors.onPrimary.withValues(alpha: 0.15),
              ),
            ),
            child: Icon(
              Icons.school_rounded,
              size: 48,
              color: colors.onPrimary,
            ),
          ),

          const SizedBox(height: 18),

          // App Name
          Text(
            controller.appName,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: colors.onPrimary,
            ),
          ),

          const SizedBox(height: 7),

          // Tagline
          Text(
            'Learn • Practice • Grow',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              color: colors.onPrimary.withValues(alpha: 0.85),
            ),
          ),

          const SizedBox(height: 15),

          // App Version
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: colors.onPrimary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: colors.onPrimary.withValues(alpha: 0.12),
              ),
            ),
            child: Text(
              'Version ${controller.appVersion}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Section Title

  Widget _sectionTitle(BuildContext context, String title) {
    final colors = Theme.of(context).colorScheme;

    return Text(
      title,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.1,
        color: colors.onSurfaceVariant,
      ),
    );
  }

  // Information Card

  Widget _infoCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final iconBackground = Color.alphaBlend(
      colors.primary.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
      ),
      colors.surface,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: colors.primary, size: 24),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    height: 1.5,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Navigation Tile

  Widget _navigationTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final iconBackground = Color.alphaBlend(
      colors.primary.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
      ),
      colors.surface,
    );

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: colors.outline),
          ),
          child: Row(
            children: [
              // Leading Icon
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary, size: 22),
              ),

              const SizedBox(width: 13),

              // Title and Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurface,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Trailing Arrow
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
