import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/course_completion_controller.dart';

class CertificatePreviewScreen extends GetView<CourseCompletionController> {
  const CertificatePreviewScreen({super.key});

  static const Color _goldColor = Color(0xFFD6B76C);
  static const Color _goldDark = Color(0xFF9C792D);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final isDark = theme.brightness == Brightness.dark;

    // Certificate paper styling
    final certificateBackground = isDark
        ? colors.surface
        : const Color(0xFFFFFEFA);

    final certificateTextColor = isDark
        ? colors.onSurface
        : const Color(0xFF172033);

    final certificateSecondaryColor = isDark
        ? colors.onSurfaceVariant
        : const Color(0xFF7B8496);

    final certificatePrimaryColor = isDark
        ? colors.primary
        : const Color(0xFF1D4FD8);

    final goldColor = isDark ? const Color(0xFFE7CB83) : _goldDark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Certificate Preview',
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
          // Certificate Preview

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: certificateBackground,
              border: Border.all(color: _goldColor, width: 3),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.20 : 0.06),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                // Institute Icon

                Icon(Icons.school_rounded, size: 42, color: colors.primary),

                const SizedBox(height: 10),

                // LMS Branding
                Text(
                  'LMS',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: certificatePrimaryColor,
                    letterSpacing: 1.5,
                  ),
                ),

                const SizedBox(height: 22),

                // Certificate Heading
                Text(
                  'CERTIFICATE',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: goldColor,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'OF COMPLETION',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: certificateTextColor,
                    letterSpacing: 1.5,
                  ),
                ),

                const SizedBox(height: 25),

                // Introduction
                Text(
                  'This certificate is proudly presented to',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: certificateSecondaryColor,
                  ),
                ),

                const SizedBox(height: 13),

                // Student Name
                Obx(() {
                  return Text(
                    controller.studentName.value,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: certificatePrimaryColor,
                    ),
                  );
                }),

                const SizedBox(height: 10),

                Container(height: 1, width: 180, color: _goldColor),

                const SizedBox(height: 18),

                // Completion Text
                Text(
                  'For successfully completing the course',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: certificateSecondaryColor,
                  ),
                ),

                const SizedBox(height: 12),

                // Course Title
                Obx(() {
                  return Text(
                    controller.courseTitle.value,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: certificateTextColor,
                    ),
                  );
                }),

                const SizedBox(height: 25),

                // Premium Certificate Icon
                Icon(
                  Icons.workspace_premium_rounded,
                  size: 55,
                  color: _goldColor,
                ),

                const SizedBox(height: 22),

                // Issue Date Label
                Text(
                  'Date of Issue',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    color: certificateSecondaryColor,
                  ),
                ),

                const SizedBox(height: 5),

                // Issue Date
                Text(
                  controller.issueDate,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: certificateTextColor,
                  ),
                ),

                const SizedBox(height: 20),

                // Authorized By
                Text(
                  'Authorized by LMS',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: certificateSecondaryColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Download Certificate Button
          SizedBox(
            height: 52,
            child: Obx(() {
              final isGenerating = controller.isGenerating.value;

              return ElevatedButton.icon(
                onPressed: isGenerating ? null : controller.generateCertificate,
                icon: isGenerating
                    ? SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.onPrimary,
                        ),
                      )
                    : const Icon(Icons.download_rounded, size: 20),
                label: Text(
                  isGenerating ? 'Preparing...' : 'Download Certificate',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimary,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  disabledBackgroundColor: colors.primary.withValues(
                    alpha: 0.55,
                  ),
                  disabledForegroundColor: colors.onPrimary.withValues(
                    alpha: 0.75,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
