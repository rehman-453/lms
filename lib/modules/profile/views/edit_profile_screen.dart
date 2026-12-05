import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';

import '../controllers/edit_profile_controller.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  const EditProfileScreen({super.key});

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
          'Edit Profile',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: colors.onSurface,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isFetchingProfile.value) {
          return Center(
            child: CircularProgressIndicator(color: colors.primary),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Image
                Center(
                  child: Column(
                    children: [
                      Obx(() {
                        final localImage = controller.profileImage.value;
                        final networkImage =
                            controller.existingProfileImageUrl.value;

                        ImageProvider? imageProvider;

                        if (localImage != null) {
                          imageProvider = FileImage(localImage);
                        } else if (networkImage.isNotEmpty) {
                          imageProvider = NetworkImage(networkImage);
                        }

                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: controller.pickProfileImage,
                              child: CircleAvatar(
                                radius: 52,
                                backgroundColor: colors.surfaceContainerHighest,
                                backgroundImage: imageProvider,
                                child: imageProvider == null
                                    ? Icon(
                                        Icons.person_rounded,
                                        size: 55,
                                        color: colors.primary,
                                      )
                                    : null,
                              ),
                            ),

                            // Camera Button
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: GestureDetector(
                                onTap: controller.pickProfileImage,
                                child: Container(
                                  height: 34,
                                  width: 34,
                                  decoration: BoxDecoration(
                                    color: colors.primary,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: colors.surface,
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.camera_alt_outlined,
                                    color: colors.onPrimary,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),

                      const SizedBox(height: 12),

                      // Change Profile Photo
                      GestureDetector(
                        onTap: controller.pickProfileImage,
                        child: Text(
                          'Change Profile Photo',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),

                      // Remove Photo
                      Obx(() {
                        final hasLocalImage =
                            controller.profileImage.value != null;

                        final hasExistingImage =
                            controller.existingProfileImageUrl.value.isNotEmpty;

                        if (!hasLocalImage && !hasExistingImage) {
                          return const SizedBox.shrink();
                        }

                        return TextButton.icon(
                          onPressed: controller.removeProfileImage,
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: colors.error,
                            size: 18,
                          ),
                          label: Text(
                            'Remove Photo',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.error,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Full Name
                _label(context, 'Full Name'),
                _textField(
                  context: context,
                  controller: controller.nameController,
                  hint: 'Enter your full name',
                  icon: Icons.person_outline_rounded,
                  validator: controller.validateName,
                ),

                const SizedBox(height: 20),

                // Email
                _label(context, 'Email Address'),
                _textField(
                  context: context,
                  controller: controller.emailController,
                  hint: 'Enter your email',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: controller.validateEmail,
                ),

                const SizedBox(height: 20),

                // Phone
                _label(context, 'Phone Number'),
                _textField(
                  context: context,
                  controller: controller.phoneController,
                  hint: 'Enter your phone number',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: controller.validatePhone,
                ),

                const SizedBox(height: 20),

                // Student ID
                _label(context, 'Student ID'),
                _textField(
                  context: context,
                  controller: controller.studentIdController,
                  hint: 'Student ID',
                  icon: Icons.badge_outlined,
                  readOnly: true,
                ),

                const SizedBox(height: 32),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: Obx(() {
                    final isLoading = controller.isLoading.value;

                    return ElevatedButton(
                      onPressed: isLoading ? null : controller.saveProfile,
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
                              'Save Changes',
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
        );
      }),
    );
  }

  // Label

  Widget _label(BuildContext context, String text) {
    final colors = Theme.of(context).colorScheme;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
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

  // Custom Text Field

  Widget _textField({
    required BuildContext context,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return CustomTextField(
      textFieldController: controller,
      hintText: hint,
      validator: validator,
      keyboardType: keyboardType,
      readOnly: readOnly,
      showBorder: true,
      fillColor: colors.surface,
      borderColor: colors.outline,
      textColor: colors.onSurface,
      fontSize: 14,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
      prefixIcon: Icon(icon, color: colors.onSurfaceVariant, size: 21),
      textInputAction: TextInputAction.next,
    );
  }
}
