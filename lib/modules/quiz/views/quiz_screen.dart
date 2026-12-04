import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/quiz_controller.dart';

class QuizScreen extends GetView<QuizController> {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Obx(
          () => Text(
            controller.quizTitle.value.isEmpty
                ? 'Course Quiz'
                : controller.quizTitle.value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colors.onSurface,
            ),
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value || controller.isStarting.value) {
            return Center(
              child: CircularProgressIndicator(color: colors.primary),
            );
          }

          if (controller.questions.isEmpty || controller.attemptId.value == 0) {
            return Center(
              child: Text(
                'Quiz could not be loaded.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurface,
                ),
              ),
            );
          }

          final question = controller.currentQuestion;
          final options = question['options'] as List;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildQuizHeader(context),

                      const SizedBox(height: 24),

                      _buildTimer(context),

                      const SizedBox(height: 24),

                      _buildProgress(context),

                      const SizedBox(height: 28),

                      Text(
                        'Question ${controller.currentQuestionIndex.value + 1} '
                        'of ${controller.totalQuestions}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: colors.primary,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        question['question']?.toString() ?? '',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                          height: 1.35,
                        ),
                      ),

                      const SizedBox(height: 24),

                      ...List.generate(options.length, (index) {
                        final option = Map<String, dynamic>.from(
                          options[index],
                        );

                        final optionId = int.parse(option['id'].toString());

                        return _buildOption(
                          context: context,
                          index: index,
                          optionId: optionId,
                          title: option['option_text'].toString(),
                        );
                      }),

                      const SizedBox(height: 20),

                      _buildQuestionInfo(context),
                    ],
                  ),
                ),
              ),

              _buildBottomNavigation(context),
            ],
          );
        }),
      ),
    );
  }

  // --------------------------------------------------
  // QUIZ HEADER
  // --------------------------------------------------

  Widget _buildQuizHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primary, colors.primary.withValues(alpha: 0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.quiz_rounded, color: Colors.white, size: 32),

          const SizedBox(height: 12),

          Text(
            'Test Your Knowledge',
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            controller.quizDescription.value.isEmpty
                ? 'Answer all questions to complete your quiz.'
                : controller.quizDescription.value,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // QUIZ TIMER
  // --------------------------------------------------

  Widget _buildTimer(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(Icons.timer_outlined, color: colors.primary),

        const SizedBox(width: 8),

        Text(
          'Time remaining',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: colors.onSurface,
          ),
        ),

        const Spacer(),

        Obx(
          () => Text(
            controller.formattedTime,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: controller.remainingSeconds.value <= 60
                  ? colors.error
                  : colors.primary,
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // QUIZ PROGRESS
  // --------------------------------------------------

  Widget _buildProgress(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Quiz Progress',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),

            Text(
              '${controller.answeredQuestions}/${controller.totalQuestions} answered',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: controller.progress,
            minHeight: 8,
            backgroundColor: colors.surfaceContainerHighest,
            color: colors.primary,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // QUIZ OPTIONS
  // --------------------------------------------------

  Widget _buildOption({
    required BuildContext context,
    required int index,
    required int optionId,
    required String title,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Obx(() {
      final isSelected = controller.isOptionSelected(optionId);

      final selectedBackground = Color.alphaBlend(
        colors.primary.withValues(alpha: isDark ? 0.28 : 0.12),
        colors.surface,
      );

      return AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 13),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        decoration: BoxDecoration(
          color: isSelected ? selectedBackground : colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? colors.primary : colors.outline,
            width: isSelected ? 2.2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.16),
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => controller.selectAnswer(optionId),
            child: Row(
              children: [
                // OPTION LETTER
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colors.primary
                        : colors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? colors.primary : colors.outline,
                    ),
                  ),
                  child: Text(
                    String.fromCharCode(65 + index),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? colors.onPrimary
                          : colors.onSurfaceVariant,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // OPTION TEXT
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 14,
                      color: colors.onSurface,
                      fontWeight: isSelected
                          ? FontWeight.w800
                          : FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // SELECTED CHECK INDICATOR
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  child: isSelected
                      ? Container(
                          key: const ValueKey('selected'),
                          width: 27,
                          height: 27,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            color: colors.onPrimary,
                            size: 18,
                          ),
                        )
                      : Icon(
                          Icons.circle_outlined,
                          key: const ValueKey('unselected'),
                          color: colors.outline,
                          size: 23,
                        ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  // --------------------------------------------------
  // QUESTION INFO
  // --------------------------------------------------

  Widget _buildQuestionInfo(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(Icons.info_outline, size: 17, color: colors.onSurfaceVariant),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            'Select one answer for each question.',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // BOTTOM NAVIGATION
  // --------------------------------------------------

  Widget _buildBottomNavigation(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final isLastQuestion =
          controller.currentQuestionIndex.value ==
          controller.totalQuestions - 1;

      final isSubmitting = controller.isSubmitting.value;

      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border(top: BorderSide(color: colors.outline)),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: controller.currentQuestionIndex.value > 0
                    ? controller.previousQuestion
                    : null,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  foregroundColor: colors.primary,
                  side: BorderSide(color: colors.outline),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Previous'),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton(
                onPressed: isSubmitting
                    ? null
                    : isLastQuestion
                    ? controller.submitQuiz
                    : controller.nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  disabledBackgroundColor: colors.primary.withValues(
                    alpha: 0.35,
                  ),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isSubmitting
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: colors.onPrimary,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(isLastQuestion ? 'Submit Quiz' : 'Next'),
              ),
            ),
          ],
        ),
      );
    });
  }
}
