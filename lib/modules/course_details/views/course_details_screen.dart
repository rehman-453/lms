import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/course_details_controller.dart';

class CourseDetailsScreen extends GetView<CourseDetailsController> {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = Theme.of(context);
      final colors = theme.colorScheme;

      if (controller.isLoading.value &&
          controller.courseDetails.value == null) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: const Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.errorMessage.value.isNotEmpty &&
          controller.courseDetails.value == null) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(title: const Text('Course Details')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.fetchCourseDetails,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      if (controller.course.isEmpty && controller.courseDetails.value == null) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: Center(
            child: Text(
              'Course not found',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.onSurface,
              ),
            ),
          ),
        );
      }

      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(context),
                _buildCourseHeader(context),
                _buildCourseStats(context),
                _buildAboutSection(context),
                _buildOutcomesSection(context),
                _buildCurriculumSection(context),
                _buildInstructorSection(context),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomBar(context),
      );
    });
  }

  // --------------------------------------------------
  // TOP BAR
  // --------------------------------------------------

  Widget _buildTopBar(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 16, 12),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: Icon(Icons.arrow_back_rounded, color: colors.onSurface),
          ),
          Expanded(
            child: Text(
              'Course Details',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: colors.onSurface,
              ),
            ),
          ),
          Obx(() {
            final favorite = controller.isFavorite;

            return IconButton(
              onPressed: controller.toggleFavorite,
              icon: Icon(
                favorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: favorite ? colors.error : colors.onSurface,
              ),
            );
          }),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // COURSE HEADER
  // --------------------------------------------------

  Widget _buildCourseHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 185,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 25,
                  bottom: 15,
                  child: Icon(
                    _getCourseIcon(controller.course['icon']?.toString()),
                    size: 125,
                    color: colors.onPrimary.withValues(alpha: 0.17),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: colors.onPrimary.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          controller.category,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                      Flexible(
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            controller.courseTitle,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: colors.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: AppColors.warning,
                size: 20,
              ),
              const SizedBox(width: 5),
              Text(
                controller.rating,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Course rating',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: colors.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              Text(
                controller.price,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: colors.tertiary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // COURSE STATS
  // --------------------------------------------------

  Widget _buildCourseStats(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: colors.outline),
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildStat(
                context,
                Icons.play_lesson_outlined,
                '${controller.totalLessons}',
                'Lessons',
              ),
            ),
            _buildVerticalDivider(context),
            Expanded(
              child: _buildStat(
                context,
                Icons.access_time_rounded,
                controller.duration,
                'Duration',
              ),
            ),
            _buildVerticalDivider(context),
            Expanded(
              child: _buildStat(
                context,
                Icons.signal_cellular_alt_rounded,
                controller.level,
                'Level',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        Icon(icon, color: colors.primary, size: 22),
        const SizedBox(height: 8),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: colors.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 11,
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider(BuildContext context) {
    return Container(
      width: 1,
      height: 48,
      color: Theme.of(context).dividerColor,
    );
  }

  // --------------------------------------------------
  // ABOUT COURSE
  // --------------------------------------------------

  Widget _buildAboutSection(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildSection(
      context: context,
      title: 'About This Course',
      child: Text(
        controller.description,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontSize: 13,
          color: colors.onSurfaceVariant,
          height: 1.5,
        ),
      ),
    );
  }

  // --------------------------------------------------
  // LEARNING OUTCOMES
  // --------------------------------------------------

  Widget _buildOutcomesSection(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildSection(
      context: context,
      title: 'What You Will Learn',
      child: Column(
        children: controller.learningOutcomes.map((outcome) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: colors.tertiary,
                  size: 19,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    outcome['title'].toString(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // --------------------------------------------------
  // COURSE CURRICULUM
  // --------------------------------------------------

  Widget _buildCurriculumSection(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildSection(
      context: context,
      title: 'Course Curriculum',
      trailing: Obx(
        () => Text(
          '${controller.curriculum.length} sections',
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 12,
            color: colors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      child: Obx(() {
        if (controller.isLoading.value &&
            controller.courseDetails.value == null) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final curriculum = controller.curriculum;
        final enrolled = controller.isEnrolled.value;

        if (curriculum.isEmpty) {
          return Text(
            'No curriculum available yet.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          );
        }

        return Column(
          children: List.generate(curriculum.length, (index) {
            final section = curriculum[index];

            final lessons =
                section['lessons'] as List<Map<String, dynamic>>? ?? [];

            final isExpanded = controller.expandedSections.contains(index);

            final completedCount = controller.completedLessonsInSection(
              lessons,
            );

            return Container(
              margin: const EdgeInsets.only(bottom: 11),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.outline),
              ),
              child: Column(
                children: [
                  // SECTION HEADER
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => controller.toggleSection(index),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  section['title']?.toString() ??
                                      'Untitled Section',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: colors.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    Text(
                                      '${lessons.length} lessons',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            fontSize: 11,
                                            color: colors.onSurfaceVariant,
                                          ),
                                    ),
                                    if (enrolled) ...[
                                      const SizedBox(width: 9),
                                      Text(
                                        '$completedCount/${lessons.length} completed',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              fontSize: 11,
                                              color:
                                                  completedCount ==
                                                          lessons.length &&
                                                      lessons.isNotEmpty
                                                  ? colors.tertiary
                                                  : colors.onSurfaceVariant,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: colors.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // SECTION LESSONS
                  if (isExpanded) ...[
                    Divider(height: 1, color: theme.dividerColor),
                    ...List.generate(lessons.length, (lessonIndex) {
                      final lesson = lessons[lessonIndex];

                      final isPreview = lesson['is_preview'] == true;
                      final canAccess = enrolled || isPreview;
                      final completed = controller.isLessonCompleted(
                        lesson['id'],
                      );

                      return InkWell(
                        onTap: () {
                          if (!canAccess) {
                            Get.snackbar(
                              'Enrollment Required',
                              'Please enroll in this course to access lessons.',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: colors.surface,
                              colorText: colors.onSurface,
                            );
                            return;
                          }

                          controller.openLesson(lesson, section: section);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                completed
                                    ? Icons.check_circle_rounded
                                    : canAccess
                                    ? Icons.play_circle_outline_rounded
                                    : Icons.lock_outline_rounded,
                                size: 20,
                                color: completed
                                    ? colors.tertiary
                                    : canAccess
                                    ? colors.primary
                                    : colors.onSurfaceVariant,
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  lesson['title']?.toString() ??
                                      'Untitled Lesson',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 12,
                                    color: colors.onSurface,
                                    fontWeight: completed
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                              if (isPreview && !enrolled) ...[
                                Text(
                                  'Preview',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    fontSize: 10,
                                    color: colors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                              ],
                              if (completed) ...[
                                Text(
                                  'Completed',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    fontSize: 10,
                                    color: colors.tertiary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                              ],
                              Text(
                                lesson['duration']?.toString() ?? 'N/A',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontSize: 11,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ],
              ),
            );
          }),
        );
      }),
    );
  }

  // --------------------------------------------------
  // INSTRUCTOR
  // --------------------------------------------------

  Widget _buildInstructorSection(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _buildSection(
      context: context,
      title: 'Your Instructor',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: colors.primaryContainer,
                child: Text(
                  controller.instructor.isNotEmpty
                      ? controller.instructor[0].toUpperCase()
                      : 'I',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.instructor,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      controller.instructorQualification.isNotEmpty
                          ? controller.instructorQualification
                          : 'Course Instructor',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (controller.instructorSpecialization.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              controller.instructorSpecialization,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          if (controller.instructorBio.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              controller.instructorBio,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // --------------------------------------------------
  // REUSABLE SECTION
  // --------------------------------------------------

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),
              ),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  // --------------------------------------------------
  // BOTTOM ENROLLMENT BUTTON
  // --------------------------------------------------

  Widget _buildBottomBar(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border(top: BorderSide(color: theme.dividerColor)),
        ),
        child: Obx(() {
          final enrolled = controller.isEnrolled.value;

          return SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: enrolled ? null : controller.enrollNow,
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                disabledBackgroundColor: colors.tertiary,
                foregroundColor: colors.onPrimary,
                disabledForegroundColor: colors.onTertiary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                enrolled ? 'Enrolled' : 'Enroll Now',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: enrolled ? colors.onTertiary : colors.onPrimary,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // --------------------------------------------------
  // COURSE ICON
  // --------------------------------------------------

  IconData _getCourseIcon(String? icon) {
    switch (icon) {
      case 'code':
        return Icons.code_rounded;
      case 'design':
        return Icons.palette_outlined;
      case 'api':
        return Icons.api_rounded;
      case 'marketing':
        return Icons.campaign_outlined;
      case 'business':
        return Icons.business_center_outlined;
      default:
        return Icons.menu_book_rounded;
    }
  }
}
