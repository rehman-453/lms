import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:lms/modules/profile/controllers/profile_controller.dart';
import 'package:lms/generated/l10n/app_localizations.dart';

import '../../../app/routes/app_routes.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, l10n),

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
                        userName.isNotEmpty ? userName : l10n.student,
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

              _sectionTitle(context, l10n.account),

              const SizedBox(height: 10),

              _item(
                context,
                Icons.person_outline,
                l10n.personalInformation,
                onTap: () {
                  Get.toNamed(AppRoutes.editProfile);
                },
              ),

              _item(
                context,
                Icons.school_outlined,
                l10n.myLearning,
                onTap: () {
                  Get.toNamed(AppRoutes.myLearning);
                },
              ),

              _item(
                context,
                Icons.workspace_premium_outlined,
                l10n.myCertificates,
                onTap: () {
                  Get.toNamed(AppRoutes.certificates);
                },
              ),

              _item(
                context,
                Icons.emoji_events_outlined,
                l10n.courseCompletion,
                onTap: () {
                  Get.toNamed(AppRoutes.courseCompletion);
                },
              ),

              const SizedBox(height: 20),

              _sectionTitle(context, l10n.preferences,),

              const SizedBox(height: 10),

              _item(
                context,
                Icons.settings_outlined,
                l10n.settings,
                onTap: () {
                  Get.toNamed(AppRoutes.settings);
                },
              ),

              const SizedBox(height: 20),

              _item(
                context,
                Icons.logout_rounded,
                l10n.logout,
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

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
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
            l10n.myProfile,
            // 'My Profile',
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



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lms/modules/profile/controllers/profile_controller.dart';

// import '../../../app/routes/app_routes.dart';
// import '../../../app/theme/app_colors.dart';
// import '../../../app/theme/app_text_styles.dart';

// class ProfileScreen extends GetView<ProfileController> {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildHeader(),

//               const SizedBox(height: 30),

//               // Profile Information (Dynamic)
//               Center(
//                 child: Obx(() {
//                   if (controller.isLoadingProfile.value) {
//                     return const Padding(
//                       padding: EdgeInsets.symmetric(vertical: 20),
//                       child: CircularProgressIndicator(
//                         color: AppColors.primary,
//                       ),
//                     );
//                   }

//                   final userName = controller.name.value;
//                   final userEmail = controller.email.value;
//                   final imageUrl = controller.profileImage.value;

//                   return Column(
//                     children: [
//                       CircleAvatar(
//                         radius: 45,
//                         backgroundColor: AppColors.lightBlue,
//                         backgroundImage: imageUrl.isNotEmpty
//                             ? NetworkImage(imageUrl)
//                             : null,
//                         onBackgroundImageError: imageUrl.isNotEmpty
//                             ? (exception, stackTrace) {
//                                 debugPrint(
//                                   'Profile image loading error: $exception',
//                                 );
//                               }
//                             : null,
//                         child: imageUrl.isEmpty
//                             ? const Icon(
//                                 Icons.person,
//                                 size: 45,
//                                 color: AppColors.primary,
//                               )
//                             : null,
//                       ),

//                       const SizedBox(height: 12),

//                       Text(
//                         userName.isNotEmpty ? userName : 'Student',
//                         style: AppTextStyles.heading(size: 20),
//                       ),

//                       Text(userEmail, style: AppTextStyles.body()),
//                     ],
//                   );
//                 }),
//               ),

//               const SizedBox(height: 30),

//               Text(
//                 'ACCOUNT',
//                 style: AppTextStyles.body(size: 11, weight: FontWeight.bold),
//               ),

//               const SizedBox(height: 10),

//               _item(
//                 Icons.person_outline,
//                 'Personal Information',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.editProfile);
//                 },
//               ),

//               _item(
//                 Icons.school_outlined,
//                 'My Learning',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.myLearning);
//                 },
//               ),

//               _item(
//                 Icons.workspace_premium_outlined,
//                 'My Certificates',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.certificates);
//                 },
//               ),

//               // Temporary testing navigation
//               _item(
//                 Icons.emoji_events_outlined,
//                 'Course Completion',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.courseCompletion);
//                 },
//               ),

//               const SizedBox(height: 15),

//               Text(
//                 'PREFERENCES',
//                 style: AppTextStyles.body(size: 11, weight: FontWeight.bold),
//               ),

//               const SizedBox(height: 10),

//               _item(
//                 Icons.settings_outlined,
//                 'Settings',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.settings);
//                 },
//               ),

//               // _item(
//               //   Icons.help_outline,
//               //   'Help & Support',
//               //   onTap: () {
//               //     Get.toNamed(AppRoutes.support);
//               //   },
//               // ),
//               const SizedBox(height: 15),

//               _item(
//                 Icons.logout_rounded,
//                 'Logout',
//                 iconColor: AppColors.error,
//                 onTap: controller.showLogoutConfirmation,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _item(
//     IconData icon,
//     String title, {
//     required VoidCallback onTap,
//     Color iconColor = AppColors.primary,
//   }) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       leading: Icon(icon, color: iconColor),
//       title: Text(
//         title,
//         style: AppTextStyles.body(
//           color: AppColors.textPrimary,
//           weight: FontWeight.w600,
//         ),
//       ),
//       trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
//       onTap: onTap,
//     );
//   }

//   Widget _buildHeader() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
//       child: Row(
//         children: [
//           InkWell(
//             onTap: Get.back,
//             borderRadius: BorderRadius.circular(12),
//             child: Container(
//               height: 42,
//               width: 42,
//               decoration: BoxDecoration(
//                 color: AppColors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: AppColors.border),
//               ),
//               child: const Icon(Icons.arrow_back_rounded, size: 20),
//             ),
//           ),
//           const SizedBox(width: 14),
//           Text('My Profile', style: AppTextStyles.heading(size: 22)),
//         ],
//       ),
//     );
//   }
// }
