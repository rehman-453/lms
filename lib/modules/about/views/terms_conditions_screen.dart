import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Terms & Conditions',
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
          _heading(context, '1. Acceptance of Terms'),
          _paragraph(
            context,
            'By accessing LMS, students agree to follow the applicable rules and conditions established by the institute.',
          ),

          _heading(context, '2. Student Accounts'),
          _paragraph(
            context,
            'Students are responsible for maintaining the confidentiality of their account credentials and for activity performed through their accounts.',
          ),

          _heading(context, '3. Course Content'),
          _paragraph(
            context,
            'Course materials are provided for educational purposes. Students must not reproduce, distribute or commercially use protected content without authorization.',
          ),

          _heading(context, '4. Acceptable Use'),
          _paragraph(
            context,
            'Students must not misuse the platform, interfere with its operation or attempt unauthorized access to accounts, data or services.',
          ),

          _heading(context, '5. Assessments'),
          _paragraph(
            context,
            'Students must complete quizzes and assessments honestly and according to the instructions provided by the institute.',
          ),

          _heading(context, '6. Certificates'),
          _paragraph(
            context,
            'Certificates may be issued subject to the completion requirements and assessment criteria defined by the institute.',
          ),

          _heading(context, '7. Account Suspension'),
          _paragraph(
            context,
            'The institute may restrict or suspend access in accordance with its applicable student policies and procedures.',
          ),

          _heading(context, '8. Changes to Terms'),
          _paragraph(
            context,
            'These terms may be revised when necessary. Students should review the latest version made available through the application.',
          ),

          _heading(context, '9. Contact'),
          _paragraph(
            context,
            'For questions about these terms, contact the institute through its officially provided support channels.',
          ),

          const SizedBox(height: 24),

          // Draft Terms Warning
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
                    'Draft terms — require review and approval by the institute before production use.',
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
