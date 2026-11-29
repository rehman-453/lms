import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../controllers/course_completion_controller.dart';

class CourseCompletionScreen extends GetView<CourseCompletionController> {
  const CourseCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Course Completion',
          style: AppTextStyles.heading(size: 20),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: controller.loadCompletedCourses,
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.completedCourses.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (controller.completedCourses.isEmpty) {
          return _emptyState();
        }

        return RefreshIndicator(
          onRefresh: controller.loadCompletedCourses,
          color: AppColors.primary,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            children: [
              _completionHeader(),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Completed Courses',
                    style: AppTextStyles.heading(size: 18),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${controller.completedCourses.length} Courses',
                      style: AppTextStyles.body(
                        size: 12,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              ...controller.completedCourses.map((course) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: _courseCard(course),
                );
              }),

              const SizedBox(height: 10),
            ],
          ),
        );
      }),
    );
  }

  // Header
  Widget _completionHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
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
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Colors.white,
              size: 48,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'Congratulations!',
            textAlign: TextAlign.center,
            style: AppTextStyles.heading(size: 25, color: Colors.white),
          ),

          const SizedBox(height: 8),

          Text(
            'You have successfully completed these courses. '
            'Your achievements are ready!',
            textAlign: TextAlign.center,
            style: AppTextStyles.body(
              size: 13,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }

  // Individual Course Card
  Widget _courseCard(Map<String, dynamic> course) {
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

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: AppColors.primary,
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
                      style: AppTextStyles.heading(size: 15),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Instructor: $instructorName',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.body(size: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 23,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Course Progress', style: AppTextStyles.body(size: 12)),

              Text(
                '${(percentage * 100).round()}%',
                style: AppTextStyles.heading(
                  size: 13,
                  color: AppColors.primary,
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
              backgroundColor: AppColors.lightBlue,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),

          const SizedBox(height: 17),

          // Lesson and Quiz Information
          Row(
            children: [
              Expanded(
                child: _progressInfo(
                  icon: Icons.menu_book_rounded,
                  title: 'Lessons',
                  value: '$completedLessons / $totalLessons',
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _progressInfo(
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
              icon: const Icon(Icons.workspace_premium_rounded, size: 19),
              label: Text(
                hasCertificate ? 'View Certificate' : 'Certificate Unavailable',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: AppColors.border,
                disabledForegroundColor: AppColors.textSecondary,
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
              icon: const Icon(Icons.rate_review_outlined, size: 19),
              label: const Text('Share Your Feedback'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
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
  Widget _progressInfo({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.body(size: 11)),

                const SizedBox(height: 3),

                Text(value, style: AppTextStyles.heading(size: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Empty State
  Widget _emptyState() {
    return RefreshIndicator(
      onRefresh: controller.loadCompletedCourses,
      color: AppColors.primary,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(25),
        children: [
          const SizedBox(height: 100),

          Container(
            height: 100,
            width: 100,
            decoration: const BoxDecoration(
              color: AppColors.lightBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.school_outlined,
              color: AppColors.primary,
              size: 55,
            ),
          ),

          const SizedBox(height: 25),

          Text(
            'No Completed Courses Yet',
            textAlign: TextAlign.center,
            style: AppTextStyles.heading(size: 20),
          ),

          const SizedBox(height: 10),

          Text(
            'Complete all lessons and pass the published quizzes '
            'to see your completed courses and earn certificates.',
            textAlign: TextAlign.center,
            style: AppTextStyles.body(size: 13),
          ),

          const SizedBox(height: 25),

          Center(
            child: ElevatedButton.icon(
              onPressed: controller.loadCompletedCourses,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Refresh'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }

    return {};
  }

  int _toInt(dynamic value) {
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  double _toDouble(dynamic value) {
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }
}
