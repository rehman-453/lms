import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/quiz_controller.dart';

class QuizResultScreen extends GetView<QuizController> {
  const QuizResultScreen({super.key});

  Map<String, dynamic> get result {
    final args = Get.arguments;

    if (args is Map) {
      return Map<String, dynamic>.from(args);
    }

    return {};
  }

  int get obtainedMarks =>
      int.tryParse(result['obtained_marks']?.toString() ?? '0') ?? 0;

  int get totalMarks =>
      int.tryParse(result['total_marks']?.toString() ?? '0') ?? 0;

  int get percentage =>
      (double.tryParse(result['percentage']?.toString() ?? '0') ?? 0).round();

  bool get passed => result['is_passed'] == true;

  int get courseId => int.tryParse(result['course_id']?.toString() ?? '0') ?? 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final score = obtainedMarks;
    final total = totalMarks;
    final percentageValue = percentage;
    final isPassed = passed;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Quiz Result',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: colors.onSurface,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              _buildResultIcon(context, isPassed),

              const SizedBox(height: 22),

              Text(
                isPassed ? 'Congratulations!' : 'Keep Practicing!',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                isPassed
                    ? 'You have successfully passed the quiz.'
                    : 'You did not reach the passing score. Try again!',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  color: colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),

              if (controller.courseTitle.value.isNotEmpty) ...[
                const SizedBox(height: 12),

                Text(
                  controller.courseTitle.value,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ],

              const SizedBox(height: 30),

              _buildScoreCard(context, score, total, percentageValue),

              const SizedBox(height: 20),

              _buildStatistics(context, score, total),

              const SizedBox(height: 20),

              if (isPassed) _buildLessonsPendingMessage(context),

              const SizedBox(height: 30),

              if (!isPassed) _buildRetakeButton(context),

              if (isPassed) _buildBackToLearningButton(context),

              const SizedBox(height: 12),

              _buildBackButton(context),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // RESULT ICON
  // --------------------------------------------------

  Widget _buildResultIcon(BuildContext context, bool isPassed) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final statusColor = isPassed ? AppColors.success : AppColors.warning;

    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        color: isPassed
            ? colors.tertiaryContainer
            : colors.surfaceContainerHighest,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isPassed ? Icons.emoji_events_rounded : Icons.school_rounded,
        size: 58,
        color: statusColor,
      ),
    );
  }

  // --------------------------------------------------
  // SCORE CARD
  // --------------------------------------------------

  Widget _buildScoreCard(
    BuildContext context,
    int score,
    int total,
    int percentage,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final progress = total == 0 ? 0.0 : (score / total).clamp(0.0, 1.0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        children: [
          Text(
            'Your Score',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            '$percentage%',
            style: theme.textTheme.headlineLarge?.copyWith(
              fontSize: 42,
              fontWeight: FontWeight.w800,
              color: colors.primary,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '$score marks obtained out of $total marks',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 20),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: colors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation(colors.primary),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // STATISTICS
  // --------------------------------------------------

  Widget _buildStatistics(BuildContext context, int score, int total) {
    final incorrect = (total - score).clamp(0, total);

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            title: 'Obtained Marks',
            value: score.toString(),
            icon: Icons.check_circle_outline,
            color: AppColors.success,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _buildStatCard(
            context,
            title: 'Remaining Marks',
            value: incorrect.toString(),
            icon: Icons.cancel_outlined,
            color: AppColors.error,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // STAT CARD
  // --------------------------------------------------

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 27),

          const SizedBox(height: 10),

          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // LESSONS PENDING MESSAGE
  // --------------------------------------------------

  Widget _buildLessonsPendingMessage(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: colors.primary),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              'Quiz passed! Complete all remaining course lessons '
              'to unlock your certificate.',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurface,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // RETAKE QUIZ BUTTON
  // --------------------------------------------------

  Widget _buildRetakeButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: controller.retakeQuiz,
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text(
          'Retake Quiz',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // BACK TO LEARNING BUTTON
  // --------------------------------------------------

  Widget _buildBackToLearningButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () => Get.back(),
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text(
          'Back to Learning',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // BACK BUTTON
  // --------------------------------------------------

  Widget _buildBackButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: () => Get.back(),
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text('Back'),
      ),
    );
  }
}
