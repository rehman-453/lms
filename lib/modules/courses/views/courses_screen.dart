import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';

import '../../../app/theme/app_colors.dart';
import '../../home/controllers/home_controller.dart';

import 'package:lms/generated/l10n/app_localizations.dart';

class CoursesScreen extends GetView<HomeController> {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await controller.fetchAllCourses();
            await controller.fetchCategories();
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(context, l10n)),
SliverToBoxAdapter(child: _buildSearchField(context, l10n)),
SliverToBoxAdapter(child: _buildCategories(context, l10n)),
SliverToBoxAdapter(child: _buildSectionHeader(context, l10n)),
              // SliverToBoxAdapter(child: _buildHeader()),
              // SliverToBoxAdapter(child: _buildSearchField(context)),
              // SliverToBoxAdapter(child: _buildCategories(context)),
              // SliverToBoxAdapter(child: _buildSectionHeader(context)),
              Obx(() {
                final courses = controller.filteredAllCourses;

                // LOADING STATE
                if (controller.isAllCoursesLoading.value) {
                  return const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                // ERROR STATE
                if (controller.allCoursesError.value.isNotEmpty &&
                    controller.allCourses.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: _buildErrorState(context, l10n),
                  );
                }

                // EMPTY STATE
                if (courses.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: _buildEmptyState(context, l10n),
                  );
                }

                // COURSES LIST
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return _buildCourseCard(context, courses[index], l10n);
                    }, childCount: courses.length),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HEADER
  // --------------------------------------------------

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.exploreCourses,
            // 'Explore Courses',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.discoverCourses,
            // 'Discover courses and learn new skills.',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // SEARCH FIELD
  // --------------------------------------------------

  Widget _buildSearchField(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomTextField(
        hintText: l10n.searchCoursesOrInstructors,
        // hintText: 'Search courses or instructors...',
        onChanged: controller.updateSearch,
        showBorder: true,

        fillColor: colors.surface,
        fontSize: 13,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),

        prefixIcon: Icon(Icons.search_rounded, color: colors.onSurfaceVariant),

        suffixIcon: Obx(() {
          if (controller.searchQuery.value.isEmpty) {
            return const SizedBox.shrink();
          }

          return IconButton(
            onPressed: controller.clearSearch,
            icon: Icon(Icons.close_rounded, color: colors.onSurfaceVariant),
          );
        }),

        borderColor: colors.outline,
        textInputAction: TextInputAction.search,
      ),
    );
  }

  // --------------------------------------------------
  // CATEGORY FILTERS
  // --------------------------------------------------

  Widget _buildCategories(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: SizedBox(
        height: 42,
        child: Obx(() {
          final categories = controller.categories;

          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 9),
            itemBuilder: (context, index) {
              final categoryName = index == 0
                  ? 'All'
                  : categories[index - 1].name;

              return Obx(() {
                final isSelected =
                    controller.selectedCategory.value == categoryName;

                return GestureDetector(
                  onTap: () {
                    controller.selectCategory(categoryName);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 19),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? colors.primary : colors.surface,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isSelected ? colors.primary : colors.outline,
                      ),
                    ),
                    child: Text(
                      categoryName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? colors.onPrimary
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                );
              });
            },
          );
        }),
      ),
    );
  }

  // --------------------------------------------------
  // SECTION HEADER
  // --------------------------------------------------

  Widget _buildSectionHeader(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 15),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.allCourses,
              // 'All Courses',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),
          ),
          Obx(() {
            return Text(
              '${controller.filteredAllCourses.length} ${l10n.courses}',
              // '${controller.filteredAllCourses.length} courses',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: colors.onSurfaceVariant,
              ),
            );
          }),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // COURSE CARD
  // --------------------------------------------------

  Widget _buildCourseCard(BuildContext context, 
  Map<String, dynamic> course,
  AppLocalizations l10n,
) {
  // Widget _buildCourseCard(Map<String, dynamic> course) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final int courseId = (course['id'] as num).toInt();

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  _getCourseIcon(course['icon']),
                  color: colors.primary,
                  size: 29,
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course['title'].toString(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '${l10n.by} ${course['instructor']}',
                      // 'By ${course['instructor']}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      course['category'].toString(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              // FAVORITE BUTTON
              Obx(() {
                final isFavorite = controller.isFavorite(courseId);

                final isLoading = controller.favoriteLoadingIds.contains(
                  courseId,
                );

                return IconButton(
                  onPressed: isLoading
                      ? null
                      : () => controller.toggleFavorite(course),
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints(
                    minWidth: 35,
                    minHeight: 35,
                  ),
                  padding: EdgeInsets.zero,
                  icon: isLoading
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.primary,
                          ),
                        )
                      : Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: isFavorite
                              ? colors.error
                              : colors.onSurfaceVariant,
                          size: 23,
                        ),
                );
              }),
            ],
          ),

          const SizedBox(height: 15),

          Divider(color: theme.dividerColor, height: 1),

          const SizedBox(height: 13),

          // COURSE INFORMATION
          Wrap(
            spacing: 16,
            runSpacing: 9,
            children: [
              _buildInfo(
                context,
                Icons.star_rounded,
                course['rating'] != null
                    ? double.parse(course['rating'].toString())
                          .toStringAsFixed(1)
                    : l10n.noRating,
                    // : 'No rating',
                AppColors.warning,
              ),

              _buildInfo(
                context,
                Icons.play_circle_outline_rounded,
                '${course['lessons_count'] ?? 0} ${l10n.lessons}',
                // '${course['lessons_count'] ?? 0} lessons',
                colors.onSurfaceVariant,
              ),

              _buildInfo(
                context,
                Icons.access_time_rounded,
                '${course['duration_minutes'] ?? 0} ${l10n.minutes}',
                // '${course['duration_minutes'] ?? 0} mins',
                colors.onSurfaceVariant,
              ),
            ],
          ),

          const SizedBox(height: 15),

          // PRICE AND DETAILS BUTTON
          Row(
            children: [
              Expanded(
                child: Text(
                  course['price'].toString(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.success,
                  ),
                ),
              ),

              SizedBox(
                height: 38,
                child: ElevatedButton(
                  onPressed: () {
                    controller.openCourse(course);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    l10n.viewDetails,
                    // 'View Details',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // COURSE INFORMATION
  // --------------------------------------------------

  Widget _buildInfo(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
  ) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 11,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // EMPTY STATE
  // --------------------------------------------------

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 95,
              height: 95,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 43,
                color: colors.primary,
              ),
            ),

            const SizedBox(height: 20),

            Text(
               l10n.noCoursesFound,
              // 'No Courses Found',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              l10n.tryDifferentSearch,
              // 'Try searching with a different keyword or category.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 13,
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 18),

            TextButton(
              onPressed: () {
                controller.clearSearch();
                controller.selectCategory('All');
              },
              child: Text(
                l10n.clearFilters
                // 'Clear Filters'
                ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // ERROR STATE
  // --------------------------------------------------

  Widget _buildErrorState(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 55,
              color: colors.onSurfaceVariant,
            ),

            const SizedBox(height: 16),

            Text(
              l10n.unableToLoadCourses,
              // 'Unable to Load Courses',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              controller.allCoursesError.value,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 13,
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 18),

            ElevatedButton.icon(
              onPressed: controller.fetchAllCourses,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(
                l10n.retry
                // 'Retry'
                ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // COURSE ICONS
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
