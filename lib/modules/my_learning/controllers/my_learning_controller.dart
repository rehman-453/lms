import 'package:get/get.dart';

import '../../home/controllers/home_controller.dart';

class MyLearningController extends GetxController {
  late final HomeController homeController;

  final RxString selectedFilter = 'All'.obs;

  final List<String> filters = ['All', 'In Progress', 'Completed'];

  @override
  void onInit() {
    super.onInit();
    homeController = Get.find<HomeController>();
  }

  // All enrolled courses with selected filter applied

  List<Map<String, dynamic>> get filteredCourses {
    final enrolled = homeController.enrolledCourses.toList();

    switch (selectedFilter.value) {
      case 'In Progress':
        return enrolled.where((course) {
          final progress = _getProgress(course);
          return progress > 0 && progress < 1;
        }).toList();

      case 'Completed':
        return enrolled.where((course) {
          return _getProgress(course) >= 1;
        }).toList();

      case 'All':
      default:
        return enrolled;
    }
  }

  // Total enrolled courses

  int get totalCourses => homeController.enrolledCourses.length;

  // Completed courses

  int get completedCourses {
    return homeController.enrolledCourses.where((course) {
      return _getProgress(course) >= 1;
    }).length;
  }

  // Courses currently in progress

  int get inProgressCourses {
    return homeController.enrolledCourses.where((course) {
      final progress = _getProgress(course);
      return progress > 0 && progress < 1;
    }).length;
  }

  // Safely read course progress

  double _getProgress(Map<String, dynamic> course) {
    final value = course['progress'];

    if (value is num) {
      return value.toDouble().clamp(0.0, 1.0);
    }

    return double.tryParse(value?.toString() ?? '')?.clamp(0.0, 1.0) ?? 0.0;
  }

  // Select course filter

  void selectFilter(String filter) {
    if (filters.contains(filter)) {
      selectedFilter.value = filter;
    }
  }

  // Open selected course

  void openCourse(Map<String, dynamic> enrolledCourse) {
    homeController.openCourse(enrolledCourse);
  }

  // Continue learning

  void continueLearning(Map<String, dynamic> enrolledCourse) {
    openCourse(enrolledCourse);
  }
}
