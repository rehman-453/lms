import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';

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

  // Filtered Certificates

  List<Map<String, dynamic>> get filteredCertificates {
    if (selectedFilter.value == 'All') {
      return certificates.toList();
    }

    return certificates
        .where((certificate) => certificate['status'] == selectedFilter.value)
        .toList();
  }

  // Total Certificates

  int get totalCertificates => certificates.length;

  // Fetch Certificates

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

  // Format Certificate Date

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

  // Format Grade

  String _formatGrade(dynamic value) {
    if (value == null) return 'N/A';

    final grade = double.tryParse(value.toString());

    if (grade == null) return value.toString();

    return '${grade.toStringAsFixed(2)}%';
  }

  // Clean Error Message

  String _cleanError(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  // Change Filter

  void changeFilter(String filter) {
    if (filters.contains(filter)) {
      selectedFilter.value = filter;
    }
  }

  // Certificate Details Dialog - Theme Aware

  void showCertificateDetails(Map<String, dynamic> certificate) {
    final certificateColor = Color(
      certificate['color'] is int ? certificate['color'] as int : 0xFF2F6BFF,
    );

    Get.dialog(
      Builder(
        builder: (dialogContext) {
          final theme = Theme.of(dialogContext);
          final colors = theme.colorScheme;

          final studentName =
              certificate['studentName']?.toString() ?? 'Student';

          final title =
              certificate['title']?.toString() ?? 'Course Certificate';

          final certificateId =
              certificate['id']?.toString() ?? 'Not available';

          final instructor =
              certificate['instructor']?.toString() ?? 'Not available';

          final issueDate =
              certificate['issueDate']?.toString() ?? 'Not available';

          final duration =
              certificate['duration']?.toString() ?? 'Not available';

          final grade = certificate['grade']?.toString() ?? 'N/A';

          final iconBackground = Color.alphaBlend(
            certificateColor.withValues(
              alpha: theme.brightness == Brightness.dark ? 0.20 : 0.10,
            ),
            colors.surface,
          );

          return Dialog(
            backgroundColor: colors.surface,
            surfaceTintColor: Colors.transparent,
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: BorderSide(color: colors.outline),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 420,
                maxHeight: MediaQuery.of(dialogContext).size.height * 0.78,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Close Button
                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        onPressed: Get.back,
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          Icons.close_rounded,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),

                    // Certificate Icon
                    Container(
                      height: 76,
                      width: 76,
                      decoration: BoxDecoration(
                        color: iconBackground,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Icon(
                        Icons.workspace_premium_rounded,
                        color: certificateColor,
                        size: 43,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Dialog Title
                    Text(
                      'Certificate Details',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'Your learning achievement',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Course Name
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: iconBackground,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: certificateColor.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'COURSE',
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            studentName,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Certificate Information
                    _detailRow(dialogContext, 'Certificate ID', certificateId),
                    _detailRow(dialogContext, 'Instructor', instructor),
                    _detailRow(dialogContext, 'Issue Date', issueDate),
                    _detailRow(dialogContext, 'Duration', duration),
                    _detailRow(
                      dialogContext,
                      'Grade',
                      grade,
                      valueColor: certificateColor,
                    ),
                    _detailRow(
                      dialogContext,
                      'Status',
                      certificate['status']?.toString() ?? 'Completed',
                      valueColor: const Color(0xFF20B486),
                    ),

                    const SizedBox(height: 22),

                    // Download Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: Obx(() {
                        final downloading = isDownloading.value;

                        return ElevatedButton.icon(
                          onPressed: downloading
                              ? null
                              : () {
                                  Get.back();
                                  downloadCertificate(certificate);
                                },
                          icon: downloading
                              ? SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: colors.onPrimary,
                                  ),
                                )
                              : const Icon(Icons.download_rounded, size: 19),
                          label: Text(
                            downloading
                                ? 'Downloading...'
                                : 'Download Certificate',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colors.primary,
                            foregroundColor: colors.onPrimary,
                            disabledBackgroundColor: colors.primary.withValues(
                              alpha: 0.55,
                            ),
                            disabledForegroundColor: colors.onPrimary
                                .withValues(alpha: 0.75),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 8),

                    // Close Button
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: Get.back,
                        style: TextButton.styleFrom(
                          foregroundColor: colors.onSurfaceVariant,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Close'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      barrierDismissible: true,
    );
  }

  // Certificate Detail Row - Theme Aware

  Widget _detailRow(
    BuildContext context,
    String label,
    dynamic value, {
    Color? valueColor,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Text(
              value?.toString() ?? 'Not available',
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: valueColor ?? colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Checks whether PDF signature exists near the beginning of the file.

  bool _hasPdfSignature(List<int> bytes) {
    const signature = [0x25, 0x50, 0x44, 0x46, 0x2D];

    final searchLimit = bytes.length < 1024 ? bytes.length : 1024;

    for (int i = 0; i <= searchLimit - signature.length; i++) {
      bool matched = true;

      for (int j = 0; j < signature.length; j++) {
        if (bytes[i + j] != signature[j]) {
          matched = false;
          break;
        }
      }

      if (matched) {
        debugPrint('PDF Signature Found At Byte: $i');
        return true;
      }
    }

    return false;
  }

  // Download, validate, save and open certificate PDF.

  Future<void> downloadCertificate(Map<String, dynamic> certificate) async {
    if (isDownloading.value) return;

    try {
      isDownloading.value = true;

      debugPrint('========== CERTIFICATE DOWNLOAD START ==========');

      final certificateId = certificate['certificateId'];

      if (certificateId == null) {
        throw Exception('Certificate ID is missing.');
      }

      debugPrint('Certificate ID: $certificateId');

      final response = await _apiServices.downloadMethod(
        ApiEndpoints.studentCertificateDownloadUrl(certificateId),
        true,
      );

      final bytes = response.bodyBytes;

      debugPrint('API Status Code: ${response.statusCode}');
      debugPrint('API Content Type: ${response.headers['content-type']}');
      debugPrint('Downloaded Bytes: ${bytes.length}');

      if (response.statusCode != 200) {
        throw Exception('Download failed. Status: ${response.statusCode}');
      }

      if (bytes.isEmpty) {
        throw Exception('Downloaded file is empty.');
      }

      // Inspect actual response bytes.

      debugPrint('First 20 PDF Bytes: ${bytes.take(20).toList()}');

      debugPrint(
        'First 20 PDF Bytes HEX: '
        '${bytes.take(20).map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ')}',
      );

      debugPrint(
        'First 20 PDF Bytes TEXT: '
        '${String.fromCharCodes(bytes.take(20))}',
      );

      // Validate PDF signature.

      final isValidPdf = _hasPdfSignature(bytes);

      debugPrint('PDF Signature Valid: $isValidPdf');

      if (!isValidPdf) {
        throw Exception(
          'Invalid PDF signature. Please check the API response.',
        );
      }

      // Get application documents directory.

      final directory = await getApplicationDocumentsDirectory();

      final certificateNumber = certificate['id']?.toString() ?? 'certificate';

      final safeFileName = certificateNumber.replaceAll(
        RegExp(r'[^a-zA-Z0-9_-]'),
        '_',
      );

      final file = File('${directory.path}/$safeFileName.pdf');

      // Save PDF bytes.

      await file.writeAsBytes(bytes, flush: true);

      if (!await file.exists() || await file.length() == 0) {
        throw Exception('Unable to save certificate PDF.');
      }

      debugPrint('PDF Saved At: ${file.path}');
      debugPrint('PDF File Size: ${await file.length()} bytes');

      // Open PDF using installed PDF viewer.

      debugPrint('Opening PDF...');

      final openResult = await OpenFilex.open(
        file.path,
        type: 'application/pdf',
      );

      debugPrint('OpenFile Result Type: ${openResult.type}');
      debugPrint('OpenFile Result Message: ${openResult.message}');

      if (openResult.type != ResultType.done) {
        throw Exception(
          openResult.message.isNotEmpty
              ? openResult.message
              : 'Unable to open PDF. Please install a PDF viewer.',
        );
      }

      Get.snackbar(
        'Success',
        'Certificate opened successfully.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(15),
      );
    } catch (e, stackTrace) {
      debugPrint('CERTIFICATE DOWNLOAD ERROR: $e');
      debugPrint('STACK TRACE: $stackTrace');

      Get.snackbar(
        'Certificate Error',
        _cleanError(e),
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        margin: const EdgeInsets.all(15),
      );
    } finally {
      isDownloading.value = false;
      debugPrint('========== CERTIFICATE DOWNLOAD END ==========');
    }
  }
}
