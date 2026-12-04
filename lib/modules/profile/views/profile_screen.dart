import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:lms/modules/profile/controllers/profile_controller.dart';

import '../../../app/routes/app_routes.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),

              const SizedBox(height: 30),

              // Dynamic Profile Information.
              Center(
                child: Obx(() {
                  if (controller.isLoadingProfile.value) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: CircularProgressIndicator(),
                    );
                  }

                  final userName = controller.name.value;
                  final userEmail = controller.email.value;
                  final imageUrl = controller.profileImage.value;

                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: colors.primaryContainer,
                        backgroundImage: imageUrl.isNotEmpty
                            ? NetworkImage(imageUrl)
                            : null,
                        onBackgroundImageError: imageUrl.isNotEmpty
                            ? (exception, stackTrace) {
                                debugPrint(
                                  'Profile image loading error: $exception',
                                );
                              }
                            : null,
                        child: imageUrl.isEmpty
                            ? Icon(
                                Icons.person,
                                size: 45,
                                color: colors.primary,
                              )
                            : null,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        userName.isNotEmpty ? userName : 'Student',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: colors.onSurface,
                        ),
                      ),

                      Text(
                        userEmail,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 30),

              _sectionTitle(context, 'ACCOUNT'),

              const SizedBox(height: 10),

              _item(
                context,
                Icons.person_outline,
                'Personal Information',
                onTap: () {
                  Get.toNamed(AppRoutes.editProfile);
                },
              ),

              _item(
                context,
                Icons.school_outlined,
                'My Learning',
                onTap: () {
                  Get.toNamed(AppRoutes.myLearning);
                },
              ),

              _item(
                context,
                Icons.workspace_premium_outlined,
                'My Certificates',
                onTap: () {
                  Get.toNamed(AppRoutes.certificates);
                },
              ),

              _item(
                context,
                Icons.emoji_events_outlined,
                'Course Completion',
                onTap: () {
                  Get.toNamed(AppRoutes.courseCompletion);
                },
              ),

              const SizedBox(height: 20),

              _sectionTitle(context, 'PREFERENCES'),

              const SizedBox(height: 10),

              _item(
                context,
                Icons.settings_outlined,
                'Settings',
                onTap: () {
                  Get.toNamed(AppRoutes.settings);
                },
              ),

              const SizedBox(height: 20),

              _item(
                context,
                Icons.logout_rounded,
                'Logout',
                iconColor: colors.error,
                onTap: controller.showLogoutConfirmation,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final colors = Theme.of(context).colorScheme;

    return Text(
      title,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.8,
        color: colors.onSurfaceVariant,
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String title, {
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: iconColor ?? colors.primary),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: colors.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
      onTap: onTap,
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 18),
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

          Text(
            'My Profile',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
