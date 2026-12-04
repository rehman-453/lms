import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/lesson_player_controller.dart';

class LessonPlayerScreen extends GetView<LessonPlayerController> {
  const LessonPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context)),
            SliverToBoxAdapter(child: _buildVideoPlayer(context)),
            SliverToBoxAdapter(child: _buildLessonInfo(context)),
            SliverToBoxAdapter(child: _buildLessonActions(context)),
            SliverToBoxAdapter(child: _buildProgress(context)),
            SliverToBoxAdapter(child: _buildCurriculum(context)),
            SliverToBoxAdapter(child: _buildStartQuizButton(context)),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 20, 15),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: Icon(Icons.arrow_back_rounded, color: colors.onSurface),
          ),
          Expanded(
            child: Text(
              'Lesson Player',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: colors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 45),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // VIDEO PLAYER
  // --------------------------------------------------

  Widget _buildVideoPlayer(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Obx(() {
      final loading = controller.isLoading.value;
      final error = controller.hasError.value;
      final player = controller.videoController;

      final isInitialized = player != null && player.value.isInitialized;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        height: 220,
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(18),
        ),
        clipBehavior: Clip.antiAlias,
        child: loading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : error || !isInitialized
            ? _buildVideoError()
            : Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: SizedBox(
                        width: player.value.size.width,
                        height: player.value.size.height,
                        child: VideoPlayer(player),
                      ),
                    ),
                  ),

                  Obx(
                    () => IconButton(
                      onPressed: controller.togglePlayPause,
                      iconSize: 58,
                      icon: Icon(
                        controller.isPlaying.value
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_fill_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 8,
                    child: _buildVideoControls(context),
                  ),
                ],
              ),
      );
    });
  }

  // --------------------------------------------------
  // VIDEO ERROR
  // --------------------------------------------------

  Widget _buildVideoError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.play_circle_outline_rounded,
              color: Colors.white,
              size: 42,
            ),
            const SizedBox(height: 10),
            const Text(
              'Video could not be loaded',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: controller.initializeVideo,
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              label: const Text(
                'Try Again',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // VIDEO CONTROLS
  // --------------------------------------------------

  Widget _buildVideoControls(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(() {
      final position = controller.videoPosition.value;
      final duration = controller.videoDuration.value;

      final maxDuration = duration > 0 ? duration : 1.0;
      final currentPosition = position.clamp(0.0, maxDuration);

      return Column(
        children: [
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 10),
            ),
            child: Slider(
              value: currentPosition,
              min: 0,
              max: maxDuration,
              activeColor: theme.colorScheme.primary,
              inactiveColor: Colors.white38,
              onChanged: controller.seekVideo,
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.formatDuration(position),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: Colors.white,
                ),
              ),
              Text(
                controller.formatDuration(duration),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  // --------------------------------------------------
  // LESSON INFORMATION
  // --------------------------------------------------

  Widget _buildLessonInfo(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final lesson = controller.currentLesson;

      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              controller.course['title']?.toString() ?? 'My Course',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              lesson['title']?.toString() ?? 'Lesson',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Lesson ${controller.currentLessonIndex.value + 1} '
              'of ${controller.totalLessons}',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    });
  }

  // --------------------------------------------------
  // PREVIOUS / NEXT LESSON
  // --------------------------------------------------

  Widget _buildLessonActions(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Obx(() {
      final currentIndex = controller.currentLessonIndex.value;
      final totalLessons = controller.totalLessons;

      final canGoPrevious = currentIndex > 0;
      final canGoNext = currentIndex < totalLessons - 1;

      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: canGoPrevious ? controller.previousLesson : null,
                icon: const Icon(Icons.skip_previous_rounded),
                label: const Text('Previous'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.primary,
                  side: BorderSide(color: colors.outline),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: ElevatedButton.icon(
                onPressed: canGoNext ? controller.nextLesson : null,
                icon: const Icon(Icons.skip_next_rounded),
                label: const Text('Next Lesson'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  disabledBackgroundColor: colors.primary.withValues(
                    alpha: 0.25,
                  ),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // --------------------------------------------------
  // COURSE PROGRESS
  // --------------------------------------------------

  Widget _buildProgress(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final progress = controller.progress.clamp(0.0, 1.0);
      final completed = controller.isCurrentLessonCompleted;
      final saving = controller.isSavingProgress.value;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Course Progress',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
                  ),
                ),

                Text(
                  '${(progress * 100).round()}%',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: colors.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: colors.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation(colors.primary),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '${controller.completedCount} of '
              '${controller.totalLessons} lessons completed',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: completed || saving
                    ? null
                    : controller.markAsCompleted,
                icon: saving
                    ? SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.primary,
                        ),
                      )
                    : Icon(
                        completed
                            ? Icons.check_circle_rounded
                            : Icons.check_circle_outline_rounded,
                      ),
                label: Text(
                  saving
                      ? 'Saving Progress...'
                      : completed
                      ? 'Lesson Completed'
                      : 'Mark as Completed',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.success,
                  disabledForegroundColor: AppColors.success,
                  side: const BorderSide(color: AppColors.success),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // --------------------------------------------------
  // COURSE CURRICULUM
  // --------------------------------------------------

  Widget _buildCurriculum(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Course Content',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),
              ),
              Text(
                '${controller.totalLessons} lessons',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Obx(() {
            return Column(
              children: List.generate(controller.lessons.length, (index) {
                final lesson = controller.lessons[index];

                final selected = controller.currentLessonIndex.value == index;

                final completed = controller.completedLessons.contains(index);

                // Selected row background
                final selectedBackground = Color.alphaBlend(
                  colors.primary.withValues(
                    alpha: theme.brightness == Brightness.dark ? 0.24 : 0.10,
                  ),
                  colors.surface,
                );

                // Icon container background
                final iconBackground = selected
                    ? colors.primary
                    : completed
                    ? Color.alphaBlend(
                        AppColors.success.withValues(alpha: 0.15),
                        colors.surface,
                      )
                    : colors.surfaceContainerHighest;

                // Icon color
                final iconColor = selected
                    ? colors.onPrimary
                    : completed
                    ? AppColors.success
                    : colors.onSurfaceVariant;

                // Icon type
                final iconData = completed
                    ? Icons.check_rounded
                    : selected
                    ? Icons.play_arrow_rounded
                    : Icons.play_circle_outline_rounded;

                return InkWell(
                  onTap: () => controller.playLesson(index),
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: selected ? selectedBackground : colors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected ? colors.primary : colors.outline,
                        width: selected ? 1.7 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        // LESSON ICON CONTAINER
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: iconBackground,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? colors.primary
                                  : completed
                                  ? AppColors.success.withValues(alpha: 0.3)
                                  : colors.outline,
                            ),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: colors.primary.withValues(
                                        alpha: 0.20,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Icon(iconData, color: iconColor, size: 23),
                        ),

                        const SizedBox(width: 13),

                        // LESSON DETAILS
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lesson['title']?.toString() ?? 'Lesson',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 13,
                                  fontWeight: selected || completed
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: colors.onSurface,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                lesson['duration']?.toString() ?? '',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontSize: 11,
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        // SELECTED / COMPLETED STATUS
                        if (selected)
                          Icon(
                            Icons.radio_button_checked_rounded,
                            color: colors.primary,
                            size: 21,
                          )
                        else if (completed)
                          Icon(
                            Icons.verified_rounded,
                            color: AppColors.success,
                            size: 21,
                          )
                        else
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: colors.onSurfaceVariant,
                            size: 14,
                          ),
                      ],
                    ),
                  ),
                );
              }),
            );
          }),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // START QUIZ
  // --------------------------------------------------

  Widget _buildStartQuizButton(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final allLessonsCompleted =
          controller.totalLessons > 0 &&
          controller.completedCount >= controller.totalLessons;

      return Container(
        margin: const EdgeInsets.fromLTRB(20, 25, 20, 0),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // QUIZ ICON CONTAINER
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.quiz_rounded,
                    color: colors.primary,
                    size: 24,
                  ),
                ),

                const SizedBox(width: 12),

                // QUIZ TITLE & DESCRIPTION
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Test Your Knowledge',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        allLessonsCompleted
                            ? 'Complete the quiz to finish your course.'
                            : 'Complete all lessons to unlock the quiz.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // START QUIZ BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: allLessonsCompleted ? controller.startQuiz : null,
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(
                  allLessonsCompleted ? 'Start Quiz' : 'Quiz Locked',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  disabledBackgroundColor: colors.primary.withValues(
                    alpha: 0.25,
                  ),
                  foregroundColor: colors.onPrimary,
                  disabledForegroundColor: colors.onPrimary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
