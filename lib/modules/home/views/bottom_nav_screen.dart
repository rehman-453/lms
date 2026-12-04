import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:lms/modules/courses/views/courses_screen.dart';
import 'package:lms/modules/favorites/views/favorites_screen.dart';
import 'package:lms/modules/home/controllers/home_controller.dart';
import 'package:lms/modules/home/controllers/home_tutorial_controller.dart';
import 'package:lms/modules/home/views/home_screen.dart';
import 'package:lms/modules/progress/views/progress_screen.dart';

class BottomNavScreen extends StatelessWidget {
  const BottomNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    final HomeTutorialController tutorialController =
        Get.find<HomeTutorialController>();

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: Obx(() {
          return IndexedStack(
            index: controller.selectedIndex.value,
            children: const [
              HomeScreen(),
              CoursesScreen(),
              FavoritesScreen(),
              ProgressScreen(),
            ],
          );
        }),
      ),

      bottomNavigationBar: Obx(
        () => NavigationBar(
          key: tutorialController.bottomNavigationKey,

          selectedIndex: controller.selectedIndex.value,

          onDestinationSelected: controller.changeTab,

          // Dynamic theme colors.
          backgroundColor: colors.surface,

          indicatorColor: colors.primary.withValues(alpha: 0.15),

          elevation: 2,

          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),

            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Courses',
            ),

            NavigationDestination(
              icon: Icon(Icons.favorite_border_rounded),
              selectedIcon: Icon(Icons.favorite_rounded),
              label: 'Favorites',
            ),

            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart_rounded),
              label: 'Progress',
            ),
          ],
        ),
      ),
    );
  }
}
