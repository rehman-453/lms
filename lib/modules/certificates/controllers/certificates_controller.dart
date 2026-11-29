import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/network/api_endpoints.dart';
import '../../../core/network/api_services.dart';

class CertificatesController extends GetxController {
  final ApiServices _apiServices = ApiServices();

  final RxString selectedFilter = 'All'.obs;
  final List<String> filters = ['All', 'Completed'];

  final RxList<Map<String, dynamic>> certificates =
      <Map<String, dynamic>>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isDownloading = false.obs;
  final RxString errorMessage = ''.obs;

  final List<int> _certificateColors = [
    0xFF2F6BFF,
    0xFF8B5CF6,
    0xFF20B486,
    0xFFE59A35,
    0xFFE05B75,
  ];

  @override
  void onInit() {
    super.onInit();
    fetchCertificates();
  }

  List<Map<String, dynamic>> get filteredCertificates {
    if (selectedFilter.value == 'All') {
      return certificates.toList();
    }

    return certificates
        .where((certificate) => certificate['status'] == selectedFilter.value)
        .toList();
  }

  int get totalCertificates => certificates.length;

  Future<void> fetchCertificates() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await _apiServices.getMethod(
        ApiEndpoints.studentCertificatesUrl,
        true,
      );

      final decoded = jsonDecode(response);

      dynamic responseData;

      if (decoded is Map<String, dynamic>) {
        responseData = decoded['data'];
      } else {
        responseData = decoded;
      }

      // Supports both data: [] and data: { certificates: [] }
      if (responseData is Map<String, dynamic>) {
        responseData =
            responseData['certificates'] ?? responseData['data'] ?? [];
      }

      if (responseData is! List) {
        throw Exception('Invalid certificates response.');
      }

      final List<Map<String, dynamic>> result = [];

      for (int i = 0; i < responseData.length; i++) {
        final item = Map<String, dynamic>.from(responseData[i]);

        final course = item['course'] is Map
            ? Map<String, dynamic>.from(item['course'])
            : <String, dynamic>{};

        final instructor = item['instructor'] is Map
            ? Map<String, dynamic>.from(item['instructor'])
            : <String, dynamic>{};

        final student = item['student'] is Map
            ? Map<String, dynamic>.from(item['student'])
            : <String, dynamic>{};

        final issuedAt = item['issued_at']?.toString() ?? '';

        result.add({
          'certificateId': item['id'],
          'id': item['certificate_number']?.toString() ?? '',
          'title':
              course['title']?.toString() ??
              item['course_title']?.toString() ??
              item['course']?.toString() ??
              'Course Certificate',
          'subtitle':
              course['description']?.toString() ??
              item['subtitle']?.toString() ??
              'Course Completion',
          'studentName':
              student['name']?.toString() ??
              item['student_name']?.toString() ??
              'Student',
          'instructor':
              instructor['name']?.toString() ??
              item['instructor_name']?.toString() ??
              'Not available',
          'issueDate': _formatDate(issuedAt),
          'duration': item['duration']?.toString() ?? 'Not available',
          'grade': _formatGrade(item['grade']),
          'status': 'Completed',
          'color': _certificateColors[i % _certificateColors.length],
          'icon': Icons.workspace_premium_rounded,
        });
      }

      certificates.assignAll(result);
    } catch (e) {
      errorMessage.value = _cleanError(e);

      Get.snackbar(
        'Error',
        errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(15),
      );
    } finally {
      isLoading.value = false;
    }
  }

  String _formatDate(String value) {
    if (value.isEmpty) return 'Not available';

    try {
      final date = DateTime.parse(value).toLocal();

      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];

      return '${date.day} ${months[date.month - 1]} ${date.year}';
    } catch (_) {
      return value;
    }
  }

  String _formatGrade(dynamic value) {
    if (value == null) return 'N/A';

    final grade = double.tryParse(value.toString());

    if (grade == null) return value.toString();

    return '${grade.toStringAsFixed(2)}%';
  }

  String _cleanError(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  void changeFilter(String filter) {
    selectedFilter.value = filter;
  }

  void showCertificateDetails(Map<String, dynamic> certificate) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.workspace_premium_rounded,
                color: Color(certificate['color'] as int),
                size: 55,
              ),
              const SizedBox(height: 14),
              const Text(
                'Certificate Details',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 18),
              _detailRow('Course', certificate['title']),
              _detailRow('Certificate ID', certificate['id']),
              _detailRow('Instructor', certificate['instructor']),
              _detailRow('Issue Date', certificate['issueDate']),
              _detailRow('Duration', certificate['duration']),
              _detailRow('Grade', certificate['grade']),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isDownloading.value
                      ? null
                      : () {
                          Get.back();
                          downloadCertificate(certificate);
                        },
                  child: const Text('Download Certificate'),
                ),
              ),
              TextButton(onPressed: Get.back, child: const Text('Close')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF7B8496), fontSize: 12),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value?.toString() ?? 'Not available',
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> downloadCertificate(Map<String, dynamic> certificate) async {
    if (isDownloading.value) return;

    try {
      isDownloading.value = true;

      final certificateId = certificate['certificateId'];

      if (certificateId == null) {
        throw Exception('Certificate ID is missing.');
      }

      final response = await _apiServices.downloadMethod(
        ApiEndpoints.studentCertificateDownloadUrl(certificateId),
        true,
      );

      if (response.bodyBytes.isEmpty) {
        throw Exception('The downloaded PDF is empty.');
      }

      final directory = await getApplicationDocumentsDirectory();

      final certificateNumber = certificate['id']?.toString() ?? 'certificate';

      final safeFileName = certificateNumber.replaceAll(
        RegExp(r'[^a-zA-Z0-9_-]'),
        '_',
      );

      final file = File('${directory.path}/$safeFileName.pdf');

      await file.writeAsBytes(response.bodyBytes, flush: true);

      Get.snackbar(
        'Download Successful',
        'Certificate saved at: ${file.path}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        margin: const EdgeInsets.all(15),
      );
    } catch (e) {
      Get.snackbar(
        'Download Failed',
        _cleanError(e),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(15),
      );
    } finally {
      isDownloading.value = false;
    }
  }
}
