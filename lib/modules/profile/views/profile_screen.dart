import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/modules/profile/controllers/profile_controller.dart';
import 'package:lms/generated/l10n/app_localizations.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(l10n),

              const SizedBox(height: 30),

              Center(
                child: Obx(() {
                  if (controller.isLoadingProfile.value) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  final userName = controller.name.value;
                  final userEmail = controller.email.value;
                  final imageUrl = controller.profileImage.value;

                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundColor: AppColors.lightBlue,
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
                            ? const Icon(
                                Icons.person,
                                size: 45,
                                color: AppColors.primary,
                              )
                            : null,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        userName.isNotEmpty ? userName : l10n.student,
                        style: AppTextStyles.heading(size: 20),
                      ),

                      Text(
                        userEmail,
                        style: AppTextStyles.body(),
                      ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 30),

              Text(
                l10n.account,
                style: AppTextStyles.body(
                  size: 11,
                  weight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              _item(
                Icons.person_outline,
                l10n.personalInformation,
                onTap: () {
                  Get.toNamed(AppRoutes.editProfile);
                },
              ),

              _item(
                Icons.school_outlined,
                l10n.myLearning,
                onTap: () {
                  Get.toNamed(AppRoutes.myLearning);
                },
              ),

              _item(
                Icons.workspace_premium_outlined,
                l10n.myCertificates,
                onTap: () {
                  Get.toNamed(AppRoutes.certificates);
                },
              ),

              _item(
                Icons.emoji_events_outlined,
                l10n.courseCompletion,
                onTap: () {
                  Get.toNamed(AppRoutes.courseCompletion);
                },
              ),

              const SizedBox(height: 15),

              Text(
                l10n.preferences,
                style: AppTextStyles.body(
                  size: 11,
                  weight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              _item(
                Icons.settings_outlined,
                l10n.settings,
                onTap: () {
                  Get.toNamed(AppRoutes.settings);
                },
              ),

              const SizedBox(height: 15),

              _item(
                Icons.logout_rounded,
                l10n.logout,
                iconColor: AppColors.error,
                onTap: controller.showLogoutConfirmation,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(
    IconData icon,
    String title, {
    required VoidCallback onTap,
    Color iconColor = AppColors.primary,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: iconColor),
      title: Text(
        title,
        style: AppTextStyles.body(
          color: AppColors.textPrimary,
          weight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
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
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            l10n.myProfile,
            style: AppTextStyles.heading(size: 22),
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
