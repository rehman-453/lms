import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favorites_controller.dart';
import '../models/favorite_model.dart';

import 'package:lms/generated/l10n/app_localizations.dart';

class FavoritesScreen extends GetView<FavoritesController> {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          color: colors.primary,
          backgroundColor: colors.surface,
          onRefresh: controller.fetchFavorites,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(context, l10n)),

              SliverToBoxAdapter(child: _buildDescription(context, l10n)),

              Obx(() {
                if (controller.isLoading.value) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: CircularProgressIndicator(color: colors.primary),
                    ),
                  );
                }

                if (controller.errorMessage.value.isNotEmpty &&
                    controller.favoritesList.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: _buildErrorState(context, l10n),
                  );
                }

                final favorites = controller.favoritesList;

                if (favorites.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: _buildEmptyState(context, l10n),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return _buildFavoriteCard(context, favorites[index], l10n);
                    }, childCount: favorites.length),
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
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.favorites,
              // 'Favorites',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),
          ),

          Obx(() {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${controller.favoritesList.length} Saved',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // DESCRIPTION
  // --------------------------------------------------

  Widget _buildDescription(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Text(
        l10n.savedCoursesDescription,
        // 'Your saved courses are all in one place.',
        style: theme.textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }

  // --------------------------------------------------
  // FAVORITE COURSE CARD
  // --------------------------------------------------

  Widget _buildFavoriteCard(BuildContext context, FavoriteModel favorite, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final course = favorite.course ?? {};

    final title = course['title']?.toString() ?? l10n.untitledCourse;
    // final title = course['title']?.toString() ?? 'Untitled Course';

    final instructor =
        course['instructor']?['user']?['name']?.toString() ??
        l10n.instructorUnavailable;
    // 'Instructor unavailable';

    final category = course['category']?['name']?.toString() ?? l10n.course;
    // final category = course['category']?['name']?.toString() ?? 'Course';

    final level = course['level']?.toString() ?? '';

    final durationMinutes =
        int.tryParse(course['duration_minutes']?.toString() ?? '') ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // COURSE ICON
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.menu_book_rounded,
              color: colors.primary,
              size: 29,
            ),
          ),

          const SizedBox(width: 13),

          // COURSE DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  instructor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 9),

                Wrap(
                  spacing: 12,
                  runSpacing: 5,
                  children: [
                    _buildInfo(
                      context,
                      Icons.category_outlined,
                      category,
                      colors.primary,
                    ),

                    if (level.isNotEmpty)
                      _buildInfo(
                        context,
                        Icons.signal_cellular_alt_rounded,
                        level,
                        colors.onSurfaceVariant,
                      ),

                    _buildInfo(
                      context,
                      Icons.access_time_rounded,
                      '$durationMinutes min',
                      colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          // REMOVE FAVORITE BUTTON
          IconButton(
            onPressed: () {
              _confirmRemove(context, favorite, title, l10n);
            },
            visualDensity: VisualDensity.compact,
            constraints: const BoxConstraints(minWidth: 35, minHeight: 35),
            icon: Icon(Icons.favorite_rounded, color: colors.error, size: 23),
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
        Icon(icon, size: 14, color: color),

        const SizedBox(width: 4),

        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 11,
            color: color,
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // REMOVE FAVORITE CONFIRMATION
  // --------------------------------------------------

  void _confirmRemove(
    BuildContext context,
    
    FavoriteModel favorite,
   
    String title,
  
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Get.dialog(
      AlertDialog(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.removeFavoriteQuestion,
          // 'Remove Favorite?',
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          l10n.removeFavoriteConfirmation(title),
          // 'Are you sure you want to remove "$title" from favorites?',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              l10n.cancel,
              // 'Cancel',
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
          ),

          TextButton(
            onPressed: () async {
              Get.back();

              final success = await controller.removeFavorite(
                favorite.courseId,
              );

              if (success) {
                Get.snackbar(
                  l10n.removed,
                  l10n.courseRemovedFromFavorites,
                  // 'Removed',
                  // 'Course removed from favorites.',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: colors.surface,
                  colorText: colors.onSurface,
                );
              } else {
                Get.snackbar(
                  'Error',
                  controller.errorMessage.value.isNotEmpty
                      ? controller.errorMessage.value
                      : l10n.unableToRemoveFavorite,
                      // : 'Unable to remove favorite course.',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: colors.surface,
                  colorText: colors.error,
                );
              }
            },
            child: Text(
              l10n.remove,
              // 'Remove',
              style: TextStyle(
                color: colors.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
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
              width: 105,
              height: 105,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border_rounded,
                size: 48,
                color: colors.primary,
              ),
            ),

            const SizedBox(height: 22),

            Text(
              l10n.noFavoritesYet,
              // 'No Favorites Yet',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 9),

            Text(
              	l10n.saveCoursesDescription,
              // 'Save courses you are interested in and find them here whenever you need them.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                color: colors.onSurfaceVariant,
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
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_rounded, size: 48, color: colors.error),

            const SizedBox(height: 12),

            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: controller.fetchFavorites,
              child:  Text(
                l10n.retry
                // 'Retry'
                ),
            ),
          ],
        ),
      ),
    );
  }
}
