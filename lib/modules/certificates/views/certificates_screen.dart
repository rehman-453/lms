import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/certificates_controller.dart';

class CertificatesScreen extends GetView<CertificatesController> {
  const CertificatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context)),
            SliverToBoxAdapter(child: _buildSummary(context)),
            SliverToBoxAdapter(child: _buildFilters(context)),
            SliverToBoxAdapter(child: _buildCertificateList(context)),
            const SliverToBoxAdapter(child: SizedBox(height: 25)),
          ],
        ),
      ),
    );
  }

  // Common Text Style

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

  // Header

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      child: Row(
        children: [
          InkWell(
            onTap: Get.back,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.outline),
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                size: 20,
                color: colors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Certificates',
                  style: _heading(context, size: 22, weight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your learning achievements',
                  style: _body(context, size: 12),
                ),
              ],
            ),
          ),
          Icon(
            Icons.workspace_premium_rounded,
            color: colors.primary,
            size: 28,
          ),
        ],
      ),
    );
  }

  // Summary Card

  Widget _buildSummary(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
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
                    theme.brightness == Brightness.dark ? 0.25 : 0.35,
                  ) ??
                  colors.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              height: 58,
              width: 58,
              decoration: BoxDecoration(
                color: colors.onPrimary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.workspace_premium_rounded,
                color: colors.onPrimary,
                size: 34,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${controller.totalCertificates}',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: colors.onPrimary,
                    ),
                  ),
                  Text(
                    'Certificates Earned',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Keep learning and achieve more!',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onPrimary.withValues(alpha: 0.75),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  // Filters

  Widget _buildFilters(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Obx(() {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 15),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: controller.filters.map((filter) {
              final selected = controller.selectedFilter.value == filter;

              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () => controller.changeFilter(filter),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? colors.primary : colors.surface,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: selected ? colors.primary : colors.outline,
                      ),
                    ),
                    child: Text(
                      filter,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: selected
                            ? colors.onPrimary
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      );
    });
  }

  // Certificate List

  Widget _buildCertificateList(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(() {
      if (controller.isLoading.value) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 65),
          child: Center(
            child: CircularProgressIndicator(color: colors.primary),
          ),
        );
      }

      if (controller.errorMessage.value.isNotEmpty &&
          controller.certificates.isEmpty) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 65),
          child: Column(
            children: [
              Icon(Icons.error_outline_rounded, size: 45, color: colors.error),
              const SizedBox(height: 12),
              Text(
                controller.errorMessage.value,
                textAlign: TextAlign.center,
                style: _body(context, size: 12),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: controller.fetchCertificates,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      final items = controller.filteredCertificates;

      if (items.isEmpty) {
        return _buildEmptyState(context);
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: items.map((certificate) {
            return _buildCertificateCard(context, certificate);
          }).toList(),
        ),
      );
    });
  }

  // Certificate Card

  Widget _buildCertificateCard(
    BuildContext context,
    Map<String, dynamic> certificate,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final color = Color(
      certificate['color'] is int
          ? certificate['color'] as int
          : colors.primary.toARGB32(),
    );

    final studentName = certificate['studentName']?.toString() ?? 'Student';

    final title = certificate['title']?.toString() ?? 'Untitled Course';

    final subtitle = certificate['subtitle']?.toString() ?? '';

    final issueDate = certificate['issueDate']?.toString() ?? 'N/A';

    final grade = certificate['grade']?.toString() ?? 'N/A';

    final previewBackground = Color.alphaBlend(
      color.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.15 : 0.06,
      ),
      colors.surface,
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        children: [
          // Certificate Preview

          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: previewBackground,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: color.withValues(alpha: 0.35)),
            ),
            child: Column(
              children: [
                Icon(Icons.workspace_premium_rounded, color: color, size: 38),
                const SizedBox(height: 7),
                Text(
                  'CERTIFICATE OF COMPLETION',
                  textAlign: TextAlign.center,
                  style: _body(
                    context,
                    size: 10,
                    weight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'This certificate is proudly presented to',
                  textAlign: TextAlign.center,
                  style: _body(context, size: 10),
                ),
                const SizedBox(height: 8),
                Text(
                  studentName,
                  textAlign: TextAlign.center,
                  style: _heading(
                    context,
                    size: 20,
                    color: colors.onSurface,
                    weight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'For successfully completing',
                  style: _body(context, size: 10),
                ),
                const SizedBox(height: 5),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: _heading(
                    context,
                    size: 14,
                    color: color,
                    weight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _certificateMeta(context, 'ISSUED ON', issueDate),
                    _certificateMeta(context, 'GRADE', grade),
                  ],
                ),
              ],
            ),
          ),

          // Certificate Information
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: _heading(context, size: 15, weight: FontWeight.w800),
                ),
                const SizedBox(height: 5),
                Text(subtitle, style: _body(context, size: 11)),
                const SizedBox(height: 13),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      color: colors.onSurfaceVariant,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(issueDate, style: _body(context, size: 11)),
                    ),
                    Text(
                      grade,
                      style: _heading(
                        context,
                        size: 13,
                        color: color,
                        weight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          controller.showCertificateDetails(certificate);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.primary,
                          side: BorderSide(color: colors.primary),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        child: const Text('View Details'),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Download Button
                    Expanded(
                      child: Obx(() {
                        final downloading = controller.isDownloading.value;

                        return ElevatedButton.icon(
                          onPressed: downloading
                              ? null
                              : () {
                                  controller.downloadCertificate(certificate);
                                },
                          icon: downloading
                              ? SizedBox(
                                  height: 17,
                                  width: 17,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: colors.onPrimary,
                                  ),
                                )
                              : const Icon(Icons.download_rounded, size: 17),
                          label: Text(downloading ? 'Opening...' : 'Download'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colors.primary,
                            foregroundColor: colors.onPrimary,
                            disabledBackgroundColor: colors.primary.withValues(
                              alpha: 0.55,
                            ),
                            disabledForegroundColor: colors.onPrimary
                                .withValues(alpha: 0.75),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Certificate Metadata

  Widget _certificateMeta(BuildContext context, String label, String value) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: _body(
            context,
            size: 8,
            color: colors.onSurfaceVariant,
            weight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: _body(
            context,
            size: 10,
            color: colors.onSurface,
            weight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Empty State

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final iconBackground = Color.alphaBlend(
      colors.primary.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
      ),
      colors.surface,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 65),
      child: Column(
        children: [
          Container(
            height: 85,
            width: 85,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.workspace_premium_outlined,
              size: 42,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'No Certificates Yet',
            style: _heading(context, size: 18, weight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            'Complete your courses to earn certificates and showcase your achievements.',
            textAlign: TextAlign.center,
            style: _body(context, size: 12),
          ),
        ],
      ),
    );
  }
}
