import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/progress_controller.dart';

import 'package:lms/generated/l10n/app_localizations.dart';

class ProgressScreen extends GetView<ProgressController> {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value && controller.courseProgress.isEmpty) {
            return Center(
              child: CircularProgressIndicator(
                color: theme.colorScheme.primary,
              ),
            );
          }

          if (controller.errorMessage.isNotEmpty &&
              controller.courseProgress.isEmpty) {
            return _buildErrorState(context, l10n);
          }

          return RefreshIndicator(
            color: theme.colorScheme.primary,
            backgroundColor: theme.colorScheme.surface,
            onRefresh: controller.refreshProgress,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: _buildHeader(context, l10n)),
                SliverToBoxAdapter(child: _buildOverview(context, l10n)),
                SliverToBoxAdapter(child: _buildStatistics(context, l10n)),
                SliverToBoxAdapter(child: _buildActivityChart(context, l10n)),
                SliverToBoxAdapter(child: _buildCourseProgress(context, l10n)),
                SliverToBoxAdapter(child: _buildRecentActivity(context, l10n)),
                const SliverToBoxAdapter(child: SizedBox(height: 25)),
              ],
            ),
          );
        }),
      ),
    );
  }

  // Common text styles

  TextStyle _heading(
    BuildContext context, {
    double size = 18,
    Color? color,
    FontWeight weight = FontWeight.w700,
  }) {
    final theme = Theme.of(context);

    return (theme.textTheme.titleLarge ?? const TextStyle()).copyWith(
      fontSize: size,
      color: color ?? theme.colorScheme.onSurface,
      fontWeight: weight,
    );
  }

  TextStyle _body(
    BuildContext context, {
    double size = 13,
    Color? color,
    FontWeight weight = FontWeight.normal,
  }) {
    final theme = Theme.of(context);

    return (theme.textTheme.bodyMedium ?? const TextStyle()).copyWith(
      fontSize: size,
      color: color ?? theme.colorScheme.onSurfaceVariant,
      fontWeight: weight,
    );
  }

  // Common card decoration

  BoxDecoration _cardDecoration(BuildContext context, {double radius = 16}) {
    final colors = Theme.of(context).colorScheme;

    return BoxDecoration(
      color: colors.surface,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: colors.outline),
    );
  }

  // Error State

  Widget _buildErrorState(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, size: 45, color: colors.error),
            const SizedBox(height: 12),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: _body(context, size: 13, color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: controller.refreshProgress,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(
                l10n.tryAgain,
                // 'Try Again'
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.myProgress,
            // 'My Progress',
            style: _heading(
              context,
              size: 25,
              color: colors.onSurface,
              weight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.trackLearningJourney,
            // 'Track your learning journey and achievements.',
            style: _body(context, size: 13),
          ),
        ],
      ),
    );
  }

  // Overall Overview

  Widget _buildOverview(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final progress = controller.overallProgress.value;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colors.primary,
              Color.lerp(
                    colors.primary,
                    colors.secondary,
                    theme.brightness == Brightness.dark ? 0.35 : 0.22,
                  ) ??
                  colors.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.overallLearningProgress,
                    // 'Overall Learning Progress',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    l10n.allCourses,
                    // 'All Courses',
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$progress%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${controller.completedLessons.value} lessons completed',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 92,
                  width: 92,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: (progress / 100).clamp(0.0, 1.0),
                          strokeWidth: 9,
                          backgroundColor: Colors.white24,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Text(
                        '$progress%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Divider(color: Colors.white24, height: 1),
            const SizedBox(height: 16),
            Row(
              children: [
                _overviewItem(
                  '${controller.totalCourses.value}',
                  l10n.enrolledCourses,
                  // 'Enrolled Courses',
                ),
                const Spacer(),
                _overviewItem(
                  '${controller.completedCourses.value}',
                  l10n.completedCourses,
                  // 'Completed Courses',
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _overviewItem(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }

  // Statistics

  Widget _buildStatistics(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final stats = [
        {
          'title': l10n.lessonsDone,
          // 'title': 'Lessons Done',
          'value': '${controller.completedLessons.value}',
          'icon': Icons.menu_book_rounded,
          'color': const Color(0xFF2F6BFF),
        },
        {
          'title': l10n.learningHours,
          // 'title': 'Learning Hours',
          'value': controller.totalLearningHours.value.toStringAsFixed(1),
          'icon': Icons.access_time_rounded,
          'color': const Color(0xFF8B5CF6),
        },
        {
          'title': l10n.quizAverage,
          // 'title': 'Quiz Average',
          'value': '${controller.averageQuizScore.value.toStringAsFixed(0)}%',
          'icon': Icons.emoji_events_rounded,
          'color': const Color(0xFF20B486),
        },
        {
          'title': l10n.totalCourses,
          // 'title': 'Total Courses',
          'value': '${controller.totalCourses.value}',
          'icon': Icons.school_rounded,
          'color': const Color(0xFFFFA629),
        },
      ];

      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.65,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];
            final itemColor = item['color'] as Color;

            final iconBackground = Color.alphaBlend(
              itemColor.withValues(
                alpha: theme.brightness == Brightness.dark ? 0.20 : 0.12,
              ),
              colors.surface,
            );

            return Container(
              padding: const EdgeInsets.all(14),
              decoration: _cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          color: iconBackground,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          item['icon'] as IconData,
                          color: itemColor,
                          size: 18,
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        child: Text(
                          item['title'] as String,
                          textAlign: TextAlign.end,
                          style: _body(
                            context,
                            size: 10,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item['value'] as String,
                    style: _heading(
                      context,
                      size: 21,
                      color: colors.onSurface,
                      weight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    });
  }

  // Learning Activity Chart

  Widget _buildActivityChart(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      final activities = controller.weeklyActivity;

      return Container(
        margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
        padding: const EdgeInsets.all(18),
        decoration: _cardDecoration(context, radius: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.learningActivity,
              // 'Learning Activity',
              style: _heading(context, size: 16),
            ),
            const SizedBox(height: 5),
            Text(
              l10n.hoursSpentLearning,
              // 'Hours spent learning',
              style: _body(context, size: 12),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${controller.activityTotalHours.value.toStringAsFixed(1)} hours',
                    style: _heading(
                      context,
                      size: 24,
                      color: colors.primary,
                      weight: FontWeight.w800,
                    ),
                  ),
                ),
                _buildPeriodSelector(context),
              ],
            ),
            const SizedBox(height: 22),
            if (controller.isActivityLoading.value)
              SizedBox(
                height: 160,
                child: Center(
                  child: CircularProgressIndicator(color: colors.primary),
                ),
              )
            else if (controller.activityErrorMessage.value.isNotEmpty)
              SizedBox(
                height: 160,
                child: Center(
                  child: Text(
                    controller.activityErrorMessage.value,
                    textAlign: TextAlign.center,
                    style: _body(context, size: 12),
                  ),
                ),
              )
            else if (activities.isEmpty)
              SizedBox(
                height: 160,
                child: Center(
                  child: Text(
                    l10n.noLearningActivity,
                    // 'No learning activity found.',
                    style: _body(context, size: 12),
                  ),
                ),
              )
            else
              SizedBox(
                height: 165,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: activities.map((activity) {
                    final hours = (activity['hours'] as num).toDouble();
                    final maxHours = controller.maxWeeklyHours;

                    final barHeight = hours <= 0 || maxHours <= 0
                        ? 4.0
                        : ((hours / maxHours) * 85).clamp(4.0, 85.0).toDouble();

                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 18,
                              child: Center(
                                child: Text(
                                  hours.toStringAsFixed(1),
                                  style: _body(context, size: 9),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Expanded(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  height: barHeight,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: colors.primary.withValues(
                                      alpha: hours == maxHours && hours > 0
                                          ? 1
                                          : 0.35,
                                    ),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 18,
                              child: Center(
                                child: Text(
                                  activity['day'] as String,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: _body(context, size: 9),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      );
    });
  }

  // Period Selector

  Widget _buildPeriodSelector(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(controller.periods.length, (index) {
          return Obx(() {
            final selected = controller.selectedPeriod.value == index;

            return GestureDetector(
              onTap: () => controller.changePeriod(index),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                decoration: BoxDecoration(
                  color: selected ? colors.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : [],
                ),
                child: Text(
                  controller.periods[index],
                  style: _body(
                    context,
                    size: 10,
                    color: selected ? colors.primary : colors.onSurfaceVariant,
                    weight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          });
        }),
      ),
    );
  }

  // Course Progress

  Widget _buildCourseProgress(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;

    return Obx(() {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 25, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.courseProgress,
                    // 'Course Progress',
                    style: _heading(context, size: 18, color: colors.onSurface),
                  ),
                ),
                Text(
                  '${controller.totalCourses.value} Courses',
                  style: _body(context, size: 12),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (controller.courseProgress.isEmpty)
              Text(
                l10n.noEnrolledCourses,
                // 'No enrolled courses found.',
                style: _body(context, size: 12),
              ),
            ...controller.courseProgress.map((course) {
              final progress = (course['progress'] as num).toDouble();
              final color = Color(course['color'] as int);

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(context, radius: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            course['title'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _body(
                              context,
                              size: 14,
                              weight: FontWeight.w700,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${(progress * 100).round()}%',
                          style: _heading(
                            context,
                            size: 13,
                            color: color,
                            weight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      course['category'] as String,
                      style: _body(context, size: 11),
                    ),
                    const SizedBox(height: 13),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        minHeight: 7,
                        backgroundColor: colors.surfaceContainerHighest,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      '${course['completedLessons']} of '
                      '${course['totalLessons']} lessons completed',
                      style: _body(context, size: 11),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      );
    });
  }

  // Recent Activity

  Widget _buildRecentActivity(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;

    return Obx(() {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              
              l10n.recentActivity,
              // 'Recent Activity',
             
              style: _heading(context, size: 18, color: colors.onSurface),
            
            ),
            const SizedBox(height: 14),
            if (controller.recentActivities.isEmpty)
              Text(
                l10n.noRecentActivities,
                // 'No recent activities found.',
                style: _body(context, size: 12),
              ),
            ...controller.recentActivities.map((activity) {
              final color = Color(activity['color'] as int);
              final isQuiz = activity['icon'] == 'quiz';

              final iconBackground = Color.alphaBlend(
                color.withValues(
                  alpha: Theme.of(context).brightness == Brightness.dark
                      ? 0.20
                      : 0.10,
                ),
                colors.surface,
              );

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(13),
                decoration: _cardDecoration(context, radius: 14),
                child: Row(
                  children: [
                    Container(
                      height: 43,
                      width: 43,
                      decoration: BoxDecoration(
                        color: iconBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        isQuiz ? Icons.quiz_rounded : Icons.menu_book_rounded,
                        color: color,
                        size: 21,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity['title'] as String,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _body(
                              context,
                              size: 13,
                              weight: FontWeight.w700,
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            activity['subtitle'] as String,
                            style: _body(context, size: 11),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            activity['type'] as String,
                            style: _body(
                              context,
                              size: 10,
                              color: color,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      activity['time'] as String,
                      style: _body(context, size: 9),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      );
    });
  }
}
