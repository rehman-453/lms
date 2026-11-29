import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';

import 'dart:io';

import '../../../core/network/api_endpoints.dart';
import '../../../core/network/api_services.dart';
import '../models/certificate_model.dart';
import '../views/certificate_preview_screen.dart';

class CourseCompletionController extends GetxController {
  final ApiServices _apiServices = ApiServices();

  // Completed courses
  final RxList<Map<String, dynamic>> completedCourses =
      <Map<String, dynamic>>[].obs;

  // Selected course
  final Rxn<Map<String, dynamic>> selectedCourse = Rxn<Map<String, dynamic>>();

  // Student information
  final RxString studentName = ''.obs;

  // Course information
  final RxInt courseId = 0.obs;
  final RxString courseTitle = ''.obs;
  final RxString instructorName = ''.obs;

  // Lesson progress
  final RxInt completedLessons = 0.obs;
  final RxInt totalLessons = 0.obs;

  // Quiz progress
  final RxInt completedQuizzes = 0.obs;
  final RxInt totalQuizzes = 0.obs;

  // Completion status
  final RxDouble completionPercentage = 0.0.obs;
  final RxBool quizCompleted = false.obs;
  final RxBool isCourseCompleted = false.obs;

  // Loading states
  final RxBool isLoading = false.obs;
  final RxBool isGenerating = false.obs;

  // Certificate
  final Rxn<CertificateModel> certificate = Rxn<CertificateModel>();

  bool _isDisposed = false;

  String get issueDate {
    final value = certificate.value?.issuedAt ?? '';

    if (value.isEmpty) return '';

    final date = DateTime.tryParse(value);

    if (date == null) return value;

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  int get totalCompletedCourses => completedCourses.length;

  @override
  void onInit() {
    super.onInit();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_isDisposed) {
        loadCompletedCourses();
      }
    });
  }

  // Safely show snackbar after current frame.
  void showErrorSnackbar(String message, {String title = 'Error'}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isDisposed || Get.context == null) return;

      Get.snackbar(
        title,
        message,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    });
  }

  // Fetch all completed courses of logged-in student.
  Future<void> loadCompletedCourses() async {
    if (_isDisposed || isLoading.value) return;

    isLoading.value = true;

    try {
      final response = await _apiServices.getMethod(
        ApiEndpoints.completedCoursesUrl,
        true,
      );

      if (_isDisposed) return;

      final dynamic decoded = jsonDecode(response);

      if (decoded is! Map<String, dynamic>) {
        throw Exception('Invalid server response.');
      }

      if (decoded['success'] != true) {
        throw Exception(
          decoded['message']?.toString() ?? 'Unable to load completed courses.',
        );
      }

      final dynamic rawData = decoded['data'];

      if (rawData is! List) {
        throw Exception('Completed courses data not found.');
      }

      final courses = rawData
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();

      completedCourses.assignAll(courses);

      // Automatically select first course if available.
      if (completedCourses.isNotEmpty) {
        selectCourse(completedCourses.first);
      } else {
        _clearSelectedCourse();
      }
    } catch (e, stackTrace) {
      debugPrint('Completed courses API error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!_isDisposed) {
        showErrorSnackbar(e.toString().replaceFirst('Exception: ', ''));
      }
    } finally {
      if (!_isDisposed) {
        isLoading.value = false;
      }
    }
  }

  // Select a course from completed courses list.
  void selectCourse(Map<String, dynamic> course) {
    selectedCourse.value = course;

    courseId.value = _toInt(course['course_id'] ?? course['id']);

    studentName.value = course['student_name']?.toString() ?? 'Student';

    courseTitle.value =
        course['course_title']?.toString() ?? course['title']?.toString() ?? '';

    instructorName.value =
        course['instructor_name']?.toString() ?? 'Instructor';

    final dynamic rawProgress = course['progress'];

    final Map<String, dynamic> progress = rawProgress is Map
        ? Map<String, dynamic>.from(rawProgress)
        : {};

    completedLessons.value = _toInt(
      progress['completed_lessons'] ?? course['completed_lessons'],
    );

    totalLessons.value = _toInt(
      progress['total_lessons'] ?? course['total_lessons'],
    );

    final percentage = _toDouble(
      progress['completion_percentage'] ?? course['completion_percentage'],
    );

    completionPercentage.value = (percentage / 100).clamp(0.0, 1.0).toDouble();

    final dynamic rawQuiz = course['quiz'];

    final Map<String, dynamic> quiz = rawQuiz is Map
        ? Map<String, dynamic>.from(rawQuiz)
        : {};

    completedQuizzes.value = _toInt(
      quiz['passed_quizzes'] ?? course['passed_quizzes'],
    );

    totalQuizzes.value = _toInt(
      quiz['total_quizzes'] ?? course['total_quizzes'],
    );

    quizCompleted.value =
        quiz['completed'] == true || course['quiz_completed'] == true;

    isCourseCompleted.value = course['is_completed'] == true;

    final dynamic certificateData = course['certificate'];

    if (certificateData is Map) {
      certificate.value = CertificateModel.fromJson(
        Map<String, dynamic>.from(certificateData),
      );
    } else {
      certificate.value = null;
    }
  }

  void _clearSelectedCourse() {
    selectedCourse.value = null;

    courseId.value = 0;
    courseTitle.value = '';
    instructorName.value = '';

    completedLessons.value = 0;
    totalLessons.value = 0;

    completedQuizzes.value = 0;
    totalQuizzes.value = 0;

    completionPercentage.value = 0;
    quizCompleted.value = false;
    isCourseCompleted.value = false;

    certificate.value = null;
  }

  int _toInt(dynamic value) {
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  double _toDouble(dynamic value) {
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  // Open selected course certificate preview.
  void openCertificate() {
    if (!isCourseCompleted.value || certificate.value == null) {
      showErrorSnackbar(
        'Certificate is not available.',
        title: 'Certificate unavailable',
      );
      return;
    }

    Get.to(() => const CertificatePreviewScreen());
  }

  // Download and open selected certificate PDF.
  Future<void> generateCertificate() async {
    if (isGenerating.value) return;

    final currentCertificate = certificate.value;

    if (currentCertificate == null) {
      showErrorSnackbar(
        'Certificate has not been issued yet.',
        title: 'Certificate unavailable',
      );
      return;
    }

    if (!isCourseCompleted.value) {
      showErrorSnackbar(
        'Complete all lessons and pass all published quizzes first.',
        title: 'Certificate unavailable',
      );
      return;
    }

    isGenerating.value = true;

    try {
      final http.Response response = await _apiServices.downloadMethod(
        ApiEndpoints.studentCertificateDownloadUrl(currentCertificate.id),
        true,
      );

      if (_isDisposed) return;

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception(
          'Certificate download failed. Status: ${response.statusCode}',
        );
      }

      if (response.bodyBytes.isEmpty) {
        throw Exception('Downloaded certificate is empty.');
      }

      final contentType = response.headers['content-type']?.toLowerCase() ?? '';

      if (!contentType.contains('application/pdf')) {
        throw Exception('Server did not return a PDF file.');
      }

      final directory = await getApplicationDocumentsDirectory();

      final fileName = '${currentCertificate.certificateNumber}.pdf'.replaceAll(
        RegExp(r'[\\/:*?"<>|]'),
        '_',
      );

      final file = File('${directory.path}/$fileName');

      await file.writeAsBytes(response.bodyBytes, flush: true);

      if (!await file.exists() || await file.length() == 0) {
        throw Exception('Unable to save certificate PDF.');
      }

      if (_isDisposed) return;

      await OpenFilex.open(file.path);
    } catch (e, stackTrace) {
      debugPrint('Certificate download error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!_isDisposed) {
        showErrorSnackbar(
          e.toString().replaceFirst('Exception: ', ''),
          title: 'Download Failed',
        );
      }
    } finally {
      if (!_isDisposed) {
        isGenerating.value = false;
      }
    }
  }

  @override
  void onClose() {
    _isDisposed = true;
    super.onClose();
  }
}
