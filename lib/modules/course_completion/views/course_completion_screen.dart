import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../controllers/course_completion_controller.dart';

class CourseCompletionScreen extends GetView<CourseCompletionController> {
  const CourseCompletionScreen({super.key});

  static const Color _successColor = Color(0xFF20B486);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Course Completion',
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
        actions: [
          IconButton(
            onPressed: controller.loadCompletedCourses,
            tooltip: 'Refresh',
            icon: Icon(Icons.refresh_rounded, color: colors.primary),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.completedCourses.isEmpty) {
          return Center(
            child: CircularProgressIndicator(color: colors.primary),
          );
        }

        if (controller.completedCourses.isEmpty) {
          return _emptyState(context);
        }

        return RefreshIndicator(
          onRefresh: controller.loadCompletedCourses,
          color: colors.primary,
          backgroundColor: colors.surface,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            children: [
              _completionHeader(context),
              const SizedBox(height: 25),

              // Completed Courses Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Completed Courses',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _primaryTint(context),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${controller.completedCourses.length} Courses',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: colors.primary,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // Course List
              ...controller.completedCourses.map((course) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: _courseCard(context, course),
                );
              }),

              const SizedBox(height: 10),
            ],
          ),
        );
      }),
    );
  }

  // Theme-aware primary tint

  Color _primaryTint(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Color.alphaBlend(
      colors.primary.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
      ),
      colors.surface,
    );
  }

  // Completion Header

  Widget _completionHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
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
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Container(
            height: 85,
            width: 85,
            decoration: BoxDecoration(
              color: colors.onPrimary.withValues(alpha: 0.16),
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.onPrimary.withValues(alpha: 0.18),
              ),
            ),
            child: Icon(
              Icons.emoji_events_rounded,
              color: colors.onPrimary,
              size: 48,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'Congratulations!',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: colors.onPrimary,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'You have successfully completed these courses. '
            'Your achievements are ready!',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              height: 1.5,
              color: colors.onPrimary.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }

  // Individual Course Card

  Widget _courseCard(BuildContext context, Map<String, dynamic> course) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final courseId = _toInt(course['course_id'] ?? course['id']);

    final courseTitle =
        course['course_title']?.toString() ??
        course['title']?.toString() ??
        'Course';

    final instructorName =
        course['instructor_name']?.toString() ?? 'Instructor';

    final progress = _asMap(course['progress']);
    final quiz = _asMap(course['quiz']);

    final completedLessons = _toInt(progress['completed_lessons']);

    final totalLessons = _toInt(progress['total_lessons']);

    final passedQuizzes = _toInt(quiz['passed_quizzes']);

    final totalQuizzes = _toInt(quiz['total_quizzes']);

    final percentage = (_toDouble(progress['completion_percentage']) / 100)
        .clamp(0.0, 1.0)
        .toDouble();

    final hasCertificate = course['certificate'] is Map;

    final iconBackground = _primaryTint(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Course Information

          Row(
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  Icons.school_rounded,
                  color: colors.primary,
                  size: 28,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      courseTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Instructor: $instructorName',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Icon(Icons.check_circle_rounded, color: _successColor, size: 23),
            ],
          ),

          const SizedBox(height: 20),

          // Course Progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Course Progress',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: colors.onSurfaceVariant,
                ),
              ),

              Text(
                '${(percentage * 100).round()}%',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 8,
              backgroundColor: colors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          ),

          const SizedBox(height: 17),

          // Lesson and Quiz Information
          Row(
            children: [
              Expanded(
                child: _progressInfo(
                  context,
                  icon: Icons.menu_book_rounded,
                  title: 'Lessons',
                  value: '$completedLessons / $totalLessons',
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _progressInfo(
                  context,
                  icon: Icons.quiz_rounded,
                  title: 'Quizzes',
                  value: '$passedQuizzes / $totalQuizzes',
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Certificate Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: hasCertificate
                  ? () {
                      controller.selectCourse(course);
                      controller.openCertificate();
                    }
                  : null,
              icon: Icon(
                Icons.workspace_premium_rounded,
                size: 19,
                color: colors.onPrimary,
              ),
              label: Text(
                hasCertificate ? 'View Certificate' : 'Certificate Unavailable',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                disabledBackgroundColor: colors.surfaceContainerHighest,
                disabledForegroundColor: colors.onSurfaceVariant,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Feedback Button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () {
                controller.selectCourse(course);

                Get.toNamed(
                  AppRoutes.courseFeedback,
                  arguments: {
                    'course_id': courseId,
                    'course_title': courseTitle,
                    'instructor_name': instructorName,
                  },
                );
              },
              icon: Icon(
                Icons.rate_review_outlined,
                size: 19,
                color: colors.primary,
              ),
              label: Text(
                'Share Your Feedback',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                side: BorderSide(color: colors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Lesson / Quiz Information

  Widget _progressInfo(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outline.withValues(alpha: 0.65)),
      ),
      child: Row(
        children: [
          Icon(icon, color: colors.primary, size: 20),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Empty State

  Widget _emptyState(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return RefreshIndicator(
      onRefresh: controller.loadCompletedCourses,
      color: colors.primary,
      backgroundColor: colors.surface,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(25),
        children: [
          const SizedBox(height: 100),

          Center(
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: _primaryTint(context),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.school_outlined,
                color: colors.primary,
                size: 55,
              ),
            ),
          ),

          const SizedBox(height: 25),

          Text(
            'No Completed Courses Yet',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Complete all lessons and pass the published quizzes '
            'to see your completed courses and earn certificates.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              height: 1.5,
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 25),

          Center(
            child: ElevatedButton.icon(
              onPressed: controller.loadCompletedCourses,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Refresh'),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Convert Dynamic Value to Map

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }

    return {};
  }

  // Convert Dynamic Value to Integer

  int _toInt(dynamic value) {
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  // Convert Dynamic Value to Double

  double _toDouble(dynamic value) {
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }
}
