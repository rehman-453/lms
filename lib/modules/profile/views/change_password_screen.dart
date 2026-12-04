import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';

import '../controllers/change_password_controller.dart';

class ChangePasswordScreen extends GetView<ChangePasswordController> {
  const ChangePasswordScreen({super.key});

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
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: colors.onSurface,
            size: 20,
          ),
        ),
        title: Text(
          'Change Password',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: colors.onSurface,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Security Information Card

              _buildSecurityCard(context),

              const SizedBox(height: 30),

              // Current Password
              _label(context, 'Current Password'),

              Obx(
                () => _passwordField(
                  context: context,
                  textController: controller.currentPasswordController,
                  hint: 'Enter current password',
                  isVisible: controller.isCurrentPasswordVisible.value,
                  onVisibilityChanged: (value) {
                    controller.isCurrentPasswordVisible.value = value;
                  },
                  validator: controller.validateCurrentPassword,
                ),
              ),

              const SizedBox(height: 22),

              // New Password
              _label(context, 'New Password'),

              Obx(
                () => _passwordField(
                  context: context,
                  textController: controller.newPasswordController,
                  hint: 'Enter new password',
                  isVisible: controller.isNewPasswordVisible.value,
                  onVisibilityChanged: (value) {
                    controller.isNewPasswordVisible.value = value;
                  },
                  validator: controller.validateNewPassword,
                ),
              ),

              const SizedBox(height: 22),

              // Confirm New Password
              _label(context, 'Confirm New Password'),

              Obx(
                () => _passwordField(
                  context: context,
                  textController: controller.confirmPasswordController,
                  hint: 'Confirm new password',
                  isVisible: controller.isConfirmPasswordVisible.value,
                  onVisibilityChanged: (value) {
                    controller.isConfirmPasswordVisible.value = value;
                  },
                  validator: controller.validateConfirmPassword,
                ),
              ),

              const SizedBox(height: 32),

              // Update Password Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: Obx(() {
                  final isLoading = controller.isLoading.value;

                  return ElevatedButton(
                    onPressed: isLoading ? null : controller.changePassword,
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
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: isLoading
                        ? SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              color: colors.onPrimary,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'Update Password',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Security Information Card

  Widget _buildSecurityCard(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final iconBackground = Color.alphaBlend(
      colors.primary.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
      ),
      colors.surface,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              Icons.lock_reset_rounded,
              color: colors.primary,
              size: 27,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Secure Your Account',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose a strong password that you do not use on other websites.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    height: 1.5,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Field Label

  Widget _label(BuildContext context, String text) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: colors.onSurface,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }

  // Password Field

  Widget _passwordField({
    required BuildContext context,
    required TextEditingController textController,
    required String hint,
    required bool isVisible,
    required ValueChanged<bool> onVisibilityChanged,
    required String? Function(String?) validator,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return CustomTextField(
      textFieldController: textController,
      hintText: hint,
      isObscure: !isVisible,
      validator: validator,
      showBorder: true,

      // Theme-aware colors
      fillColor: colors.surface,
      borderColor: colors.outline,
      textColor: colors.onSurface,

      fontSize: 14,

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),

      // Prefix Icon
      prefixIcon: Icon(
        Icons.lock_outline_rounded,
        color: colors.onSurfaceVariant,
        size: 21,
      ),

      // Password Visibility Toggle
      suffixIcon: IconButton(
        onPressed: () => onVisibilityChanged(!isVisible),
        tooltip: isVisible ? 'Hide password' : 'Show password',
        icon: Icon(
          isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: colors.onSurfaceVariant,
          size: 21,
        ),
      ),

      textInputAction: TextInputAction.next,
    );
  }
}
