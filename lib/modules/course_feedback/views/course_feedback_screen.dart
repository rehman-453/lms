import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/course_feedback_controller.dart';

class CourseFeedbackScreen extends GetView<CourseFeedbackController> {
  const CourseFeedbackScreen({super.key});

  static const Color _starColor = Color(0xFFFFB547);
  static const Color _successColor = Color(0xFF20B486);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: colors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: Get.back,
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: colors.onSurface),
        ),
        title: Text(
          'Course Feedback',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: colors.onSurface,
          ),
        ),
      ),
      body: Obx(
        () => controller.isSubmitted.value
            ? _buildSuccessView(context)
            : _buildFeedbackForm(context),
      ),
    );
  }

  // Common Primary Tint

  Color _primaryTint(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Color.alphaBlend(
      colors.primary.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
      ),
      colors.surface,
    );
  }

  // Feedback Form

  Widget _buildFeedbackForm(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCourseCard(context),

            const SizedBox(height: 24),

            // Course Rating
            _buildRatingCard(
              context,
              title: 'Rate this Course',
              subtitle: 'How would you rate your learning experience?',
              rating: controller.courseRating,
              onRatingChanged: controller.setCourseRating,
            ),

            const SizedBox(height: 16),

            // Instructor Rating
            _buildRatingCard(
              context,
              title: 'Rate your Instructor',
              subtitle: 'How was the instructor’s teaching?',
              rating: controller.instructorRating,
              onRatingChanged: controller.setInstructorRating,
            ),

            const SizedBox(height: 20),

            // Feedback Input
            _buildFeedbackField(context),

            const SizedBox(height: 24),

            // Submit Button
            Obx(() {
              final isSubmitting = controller.isSubmitting.value;

              return SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: isSubmitting ? null : controller.submitFeedback,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    disabledBackgroundColor: colors.primary.withValues(
                      alpha: 0.55,
                    ),
                    disabledForegroundColor: colors.onPrimary.withValues(
                      alpha: 0.75,
                    ),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: isSubmitting
                      ? SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: colors.onPrimary,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Submit Feedback',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: colors.onPrimary,
                          ),
                        ),
                ),
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Course Information Card

  Widget _buildCourseCard(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.primary,
            Color.lerp(
                  colors.primary,
                  colors.secondary,
                  theme.brightness == Brightness.dark ? 0.30 : 0.22,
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
              color: colors.onPrimary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.school_rounded,
              color: colors.onPrimary,
              size: 30,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'COURSE COMPLETED',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                    color: colors.onPrimary.withValues(alpha: 0.75),
                  ),
                ),

                const SizedBox(height: 6),

                Obx(
                  () => Text(
                    controller.courseTitle.value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: colors.onPrimary,
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                Obx(
                  () => Text(
                    'Instructor: ${controller.instructorName.value}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: colors.onPrimary.withValues(alpha: 0.80),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Rating Card

  Widget _buildRatingCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required RxInt rating,
    required Function(int) onRatingChanged,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 16),

          // Interactive Rating Stars
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starNumber = index + 1;
                final selected = starNumber <= rating.value;

                return IconButton(
                  onPressed: () => onRatingChanged(starNumber),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 48,
                  ),
                  tooltip: '$starNumber stars',
                  icon: Icon(
                    selected ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 38,
                    color: selected
                        ? _starColor
                        : colors.onSurfaceVariant.withValues(alpha: 0.40),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 8),

          // Rating Label
          Obx(
            () => Center(
              child: Text(
                _ratingLabel(rating.value),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: rating.value > 0
                      ? colors.primary
                      : colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Rating Description

  String _ratingLabel(int rating) {
    switch (rating) {
      case 1:
        return 'Poor';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      case 4:
        return 'Very Good';
      case 5:
        return 'Excellent!';
      default:
        return 'Tap a star to rate';
    }
  }

  // Feedback Input Field

  Widget _buildFeedbackField(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Feedback',
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Share your thoughts or suggestions (optional)',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 14),

          TextFormField(
            controller: controller.feedbackController,
            maxLines: 5,
            maxLength: 500,
            cursorColor: colors.primary,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              color: colors.onSurface,
            ),
            decoration: InputDecoration(
              hintText: 'Write your feedback here...',
              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 13,
                color: colors.onSurfaceVariant,
              ),
              filled: true,
              fillColor: colors.surfaceContainerHighest,
              counterStyle: theme.textTheme.bodySmall?.copyWith(
                fontSize: 11,
                color: colors.onSurfaceVariant,
              ),
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colors.outline),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colors.outline),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colors.primary, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colors.error),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colors.error, width: 1.5),
              ),
              errorStyle: theme.textTheme.bodySmall?.copyWith(
                color: colors.error,
                fontSize: 11,
              ),
            ),
            validator: (value) {
              if ((value ?? '').trim().length > 500) {
                return 'Feedback cannot exceed 500 characters.';
              }

              return null;
            },
          ),
        ],
      ),
    );
  }

  // Success View

  Widget _buildSuccessView(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final iconBackground = Color.alphaBlend(
      _successColor.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.20 : 0.12,
      ),
      colors.surface,
    );

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Success Icon

            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                color: iconBackground,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: _successColor,
                size: 72,
              ),
            ),

            const SizedBox(height: 24),

            // Thank You Heading
            Text(
              'Thank You!',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: 12),

            // Success Description
            Text(
              'Your feedback has been submitted successfully. '
              'Your opinion helps us improve the learning experience.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                height: 1.5,
                color: colors.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            // Submitted Ratings
            _buildSubmittedRatings(context),

            const SizedBox(height: 30),

            // Done Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: Get.back,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'Done',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Submitted Ratings Card

  Widget _buildSubmittedRatings(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Column(
        children: [
          _submittedRatingRow(
            context,
            'Course Rating',
            controller.courseRating,
          ),

          const SizedBox(height: 12),

          Divider(color: colors.outline, height: 1),

          const SizedBox(height: 12),

          _submittedRatingRow(
            context,
            'Instructor Rating',
            controller.instructorRating,
          ),
        ],
      ),
    );
  }

  // Submitted Rating Row

  Widget _submittedRatingRow(BuildContext context, String title, RxInt rating) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.onSurface,
              ),
            ),
          ),

          Row(
            children: [
              const Icon(Icons.star_rounded, color: _starColor, size: 20),

              const SizedBox(width: 4),

              Text(
                '${rating.value}/5',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
