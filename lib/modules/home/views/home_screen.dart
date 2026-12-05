import 'package:flutter/material.dart';
import 'package:lms/generated/l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/home_controller.dart';
import '../controllers/home_tutorial_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late AppLocalizations l10n;

  late final HomeController controller;
  late final HomeTutorialController tutorialController;

  final ScrollController _homeScrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    controller = Get.find<HomeController>();
    tutorialController = Get.find<HomeTutorialController>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) return;

      // Start the tutorial from the top of the Home screen.
      if (_homeScrollController.hasClients) {
        _homeScrollController.jumpTo(0);
      }

      await tutorialController.showTutorial(context);
    });
  }

  @override
  void dispose() {
    _homeScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(child: _buildHomeContent(context)),
    );
  }

  // --------------------------------------------------
  // HOME CONTENT
  // --------------------------------------------------

  Widget _buildHomeContent(BuildContext context) {
    return CustomScrollView(
      controller: _homeScrollController,
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 24),

                // _buildSearchBar(),
                // const SizedBox(height: 24),
                _buildWelcomeCard(context),
                const SizedBox(height: 24),

                _buildStats(context),
                const SizedBox(height: 28),

                _buildSectionHeader(
                  context: context,
                  title: l10n.continueLearning,
                  // title: 'Continue Learning',
                  action: l10n.seeAll,
                  // action: 'See All',
                  onTap: controller.openAllCourses,
                ),
                const SizedBox(height: 14),

                _buildContinueLearning(context),
                const SizedBox(height: 28),

                _buildSectionHeader(
                  context: context,
                  title: l10n.exploreCategories,
                  action: l10n.seeAll,
                  // action: 'See All',
                  onTap: controller.openAllCourses,
                ),
                const SizedBox(height: 14),

                _buildCategories(context),
                const SizedBox(height: 28),

                _buildSectionHeader(
                  context: context,
                  title: l10n.popularCourses,
                  // title: 'Popular Courses',
                  action: l10n.seeAll,
                  onTap: controller.openAllCourses,
                ),
                const SizedBox(height: 14),

                _buildPopularCourses(context),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(BuildContext context) {
    return Container(
      key: tutorialController.welcomeKey,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                   l10n.goodToSeeYou,
                  // 'Good to see you,',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 5),
                Obx(
                  () => Text(
                    '${controller.studentName.value} 👋',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // NOTIFICATION BUTTON
          // _iconButton(
          //   icon: Icons.notifications_none_rounded,
          //   onTap: controller.openNotifications,
          // ),
          const SizedBox(width: 10),

          // PROFILE BUTTON
          Obx(() {
            final name = controller.studentName.value;
            final imageUrl = controller.studentProfileImage.value;

            return GestureDetector(
              key: tutorialController.profileKey,
              onTap: controller.openProfile,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary
                        .withValues(alpha: 0.25),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.primary
                          .withValues(alpha: 0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 19,
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest,
                      child: imageUrl.isNotEmpty
                          ? ClipOval(
                              child: Image.network(
                                imageUrl,
                                width: 38,
                                height: 38,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return _buildInitialAvatar(context, name);
                                },
                              ),
                            )
                          : _buildInitialAvatar(context, name),
                    ),

                    // SMALL PROFILE BADGE
                    Positioned(
                      bottom: -3,
                      right: -3,
                      child: Container(
                        width: 17,
                        height: 17,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          size: 10,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // INITIAL AVATAR
  Widget _buildInitialAvatar(BuildContext context, String name) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        shape: BoxShape.circle,
      ),
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : 'S',
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // --------------------------------------------------
  // SEARCH BAR
  // --------------------------------------------------

  // Widget _buildSearchBar() {
  //   return Container(
  //     key: tutorialController.searchKey,
  //     height: 54,
  //     padding: const EdgeInsets.symmetric(horizontal: 15),
  //     decoration: BoxDecoration(
  //       color: AppColors.white,
  //       borderRadius: BorderRadius.circular(16),
  //       border: Border.all(color: AppColors.border),
  //     ),
  //     child: Row(
  //       children: [
  //         const Icon(
  //           Icons.search_rounded,
  //           color: AppColors.textSecondary,
  //           size: 23,
  //         ),
  //         const SizedBox(width: 10),
  //         Expanded(
  //           child: CustomTextField(
  //             onChanged: controller.updateSearch,
  //             hintText: 'Search courses, topics...',
  //             showBorder: false,
  //             contentPadding: EdgeInsets.zero,
  //             fontSize: 13,
  //             fillColor: Colors.transparent,

  //             textInputAction: TextInputAction.search,
  //           ),
  //         ),
  //         const Icon(Icons.tune_rounded, color: AppColors.primary, size: 22),
  //       ],
  //     ),
  //   );
  // }

  // --------------------------------------------------
  // WELCOME BANNER
  // --------------------------------------------------

  Widget _buildWelcomeCard(BuildContext context) {
    return Container(
      key: tutorialController.bannerKey,
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              height: 130,
              width: 130,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  l10n.yourLearningJourney,
                  // 'YOUR LEARNING JOURNEY',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 17),
              Text(
                l10n.keepLearningKeepGrowing,
                // 'Keep Learning,\nKeep Growing!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  height: 1.3,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                l10n.exploreNewSkillsAndAchieveYourGoals,
                // 'Explore new skills and achieve your goals.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 19),
              ElevatedButton(
                onPressed: controller.openAllCourses,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Theme.of(context).colorScheme.primary,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.exploreCourses,
                      // 'Explore Courses',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 7),
                    Icon(Icons.arrow_forward_rounded, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // STATS
  // --------------------------------------------------

  Widget _buildStats(BuildContext context) {
    return Obx(() {
      if (controller.isEnrollmentsLoading.value &&
          controller.enrolledCourses.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (controller.enrollmentsError.value.isNotEmpty &&
          controller.enrolledCourses.isEmpty) {
        return _emptyState(
          context: context,
          icon: Icons.cloud_off_outlined,
          title: l10n.unableToLoadDashboard,
          // title: 'Unable to load dashboard',
          subtitle: controller.enrollmentsError.value,
        );
      }

      final enrolledCount = controller.enrolledCoursesCount;
      final completedCount = controller.completedCoursesCount;
      final inProgressCount = controller.inProgressCoursesCount;

      return Row(
        children: [
          Expanded(
            child: _statCard(
              context: context,
              icon: Icons.menu_book_rounded,
              title: l10n.enrolled,
              // title: 'Enrolled',
              value: '$enrolledCount',
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _statCard(
              context: context,
              icon: Icons.check_circle_outline_rounded,
              title: l10n.completed,
              // title: 'Completed',
              value: '$completedCount',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _statCard(
              context: context,
              icon: Icons.play_circle_outline_rounded,
              title: l10n.inProgress,
              // title: 'In Progress',
              value: '$inProgressCount',
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      );
    });
  }

  Widget _statCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 21),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 10,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // SECTION HEADER
  // --------------------------------------------------

  Widget _buildSectionHeader({
    required BuildContext context,
    required String title,
    required String action,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: 12,
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // CONTINUE LEARNING
  // --------------------------------------------------

  Widget _buildContinueLearning(BuildContext context) {
    return Obx(() {
      final courses = controller.recentCourses;

      if (controller.isDashboardLoading.value && courses.isEmpty) {
        return const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      if (courses.isEmpty) {
        return Container(
          key: tutorialController.continueLearningKey,
          child: _emptyState(
            context: context,
            icon: Icons.school_outlined,
            title: l10n.noCoursesInProgress,
            // title: 'No courses in progress',
            subtitle: l10n.enrollInCourseToStartLearning,
            // subtitle: 'Enroll in a course to start learning.',
          ),
        );
      }

      return Container(
        key: tutorialController.continueLearningKey,
        child: SizedBox(
          height: 165,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: courses.length,
            separatorBuilder: (_, __) => const SizedBox(width: 13),
            itemBuilder: (context, index) {
              final apiCourse = courses[index];

              final progress = (apiCourse.progress.completionPercentage / 100)
                  .clamp(0.0, 1.0);

              final course = {
                'id': apiCourse.course.id,
                'title': apiCourse.course.title,
                'instructor':
                    apiCourse.course.instructor?.name ?? l10n.instructor,
                // 'instructor': apiCourse.course.instructor?.name ?? 'Instructor',
                'progress': progress,
              };

              return GestureDetector(
                onTap: () => controller.openCourse(course),
                child: Container(
                  width: 245,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 39,
                            width: 39,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(
                              Icons.play_circle_outline_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${double.parse(apiCourse.progress.completionPercentage.toString()).toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '')}%',
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        apiCourse.course.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        apiCourse.course.instructor?.name ?? 'Instructor',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                          valueColor: AlwaysStoppedAnimation(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  // --------------------------------------------------
  // CATEGORIES
  // --------------------------------------------------

  Widget _buildCategories(BuildContext context) {
    return Obx(() {
      final categories = [
        'All',
        ...controller.categories.map((category) => category.name),
      ];

      final selectedCategory = controller.selectedCategory.value;

      return Container(
        key: tutorialController.categoriesKey,
        child: SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 9),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = selectedCategory == category;

              return GestureDetector(
                onTap: () => controller.selectCategory(category),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  // --------------------------------------------------
  // POPULAR COURSES
  // --------------------------------------------------

  Widget _buildPopularCourses(BuildContext context) {
    return Obx(() {
      final search = controller.searchQuery.value;
      final category = controller.selectedCategory.value;

      // LOADING STATE
      if (controller.isCoursesLoading.value) {
        return Container(
          key: tutorialController.popularCoursesKey,
          height: 180,
          alignment: Alignment.center,
          child: const CircularProgressIndicator(),
        );
      }

      // ERROR STATE
      if (controller.coursesError.value.isNotEmpty) {
        return Container(
          key: tutorialController.popularCoursesKey,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                Icons.wifi_off_rounded,
                size: 40,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 10),
              Text(l10n.unableToLoadCourses,
              // Text(
                // 'Unable to load courses',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 10),
              Text(controller.coursesError.value, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: controller.fetchPopularCourses,
                child: Text(l10n.retry),
                // child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      final courses = controller.filteredCourses;

      // EMPTY STATE
      if (courses.isEmpty) {
        return Container(
          key: tutorialController.popularCoursesKey,
          child: _emptyState(
            context: context,
            icon: Icons.search_off_rounded,
            title: l10n.noCoursesFound,
            // title: 'No courses found',
            subtitle: search.isNotEmpty || category != 'All'
                ? l10n.tryChangingYourSearchOrCategory
                : l10n.coursesWillAppearHereSoon,
            // ? 'Try changing your search or category.'
            // : 'Courses will appear here soon.',
          ),
        );
      }

      // COURSE LIST
      return Container(
        key: tutorialController.popularCoursesKey,
        child: Column(
          children: courses.map((course) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: _buildCourseCard(context, course),
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildCourseCard(BuildContext context, Map<String, dynamic> course) {
    return GestureDetector(
      onTap: () => controller.openCourse(course),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Row(
          children: [
            Container(
              height: 75,
              width: 75,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                _courseIcon(course['category']?.toString() ?? ''),
                color: Theme.of(context).colorScheme.primary,
                size: 32,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course['category']?.toString() ?? l10n.general,
                    // course['category']?.toString() ?? 'General',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    course['title']?.toString() ?? l10n.untitledCourse,
                    // course['title']?.toString() ?? 'Untitled Course',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    course['instructor']?.toString() ?? 'Instructor',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.warning,
                        size: 14,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${course['rating'] ?? '4.8'}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(width: 9),
                      Icon(
                        Icons.access_time_rounded,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        size: 13,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        course['duration']?.toString() ?? l10n.sixHours,
                        // course['duration']?.toString() ?? '6 hours',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            Obx(() {
              final courseId = (course['id'] as num).toInt();

              final isFavorite = controller.favoriteCourseIds.contains(
                courseId,
              );

              return GestureDetector(
                onTap: () => controller.toggleFavorite(course),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Icon(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                    size: 21,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HELPERS
  // --------------------------------------------------

  Widget _iconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 43,
        width: 43,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Icon(
          icon,
          color: Theme.of(context).colorScheme.onSurface,
          size: 21,
        ),
      ),
    );
  }

  Widget _emptyState({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 35,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  IconData _courseIcon(String category) {
    switch (category.toLowerCase()) {
      case 'development':
      case 'programming':
        return Icons.code_rounded;

      case 'design':
      case 'ui/ux':
        return Icons.palette_outlined;

      case 'business':
        return Icons.business_center_outlined;

      case 'marketing':
        return Icons.campaign_outlined;

      case 'data science':
        return Icons.analytics_outlined;

      default:
        return Icons.school_outlined;
    }
  }
}
