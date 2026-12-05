import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Privacy Policy',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 20,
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
          _heading(context, '1. Introduction'),
          _paragraph(
            context,
            'This Privacy Policy explains how LMS may collect, use and protect information when students use the application.',
          ),

          _heading(context, '2. Information We Collect'),
          _paragraph(
            context,
            'The platform may process student information such as name, email address, profile details, course enrollments, quiz results and learning progress.',
          ),

          _heading(context, '3. How We Use Information'),
          _paragraph(
            context,
            'Information may be used to manage student accounts, provide course access, track learning progress, display results and communicate important updates.',
          ),

          _heading(context, '4. Data Protection'),
          _paragraph(
            context,
            'We intend to apply reasonable security measures to protect student information against unauthorized access, alteration or disclosure.',
          ),

          _heading(context, '5. Third-Party Services'),
          _paragraph(
            context,
            'Some application features may use third-party services for authentication, notifications, video delivery or other functionality.',
          ),

          _heading(context, '6. Student Responsibilities'),
          _paragraph(
            context,
            'Students should keep their login credentials confidential and report any suspected unauthorized account activity.',
          ),

          _heading(context, '7. Policy Updates'),
          _paragraph(
            context,
            'This policy may be updated as the application and its services evolve. Updated terms should be made available through the application.',
          ),

          _heading(context, '8. Contact'),
          _paragraph(
            context,
            'For privacy-related questions, contact your institute through its officially provided support channels.',
          ),

          const SizedBox(height: 24),

          // Draft Policy Warning
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: colors.errorContainer,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colors.error.withValues(alpha: 0.30)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline_rounded, color: colors.error, size: 21),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    'Draft policy — requires review and approval by the institute before production use.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                      color: colors.onErrorContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Section Heading

  Widget _heading(BuildContext context, String title) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: colors.onSurface,
        ),
      ),
    );
  }

  // Paragraph

  Widget _paragraph(BuildContext context, String text) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        fontSize: 13,
        height: 1.6,
        color: colors.onSurfaceVariant,
      ),
    );
  }
}
