
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/app/routes/app_routes.dart';
import 'package:lms/app/theme/app_colors.dart';
import 'package:lms/app/theme/app_text_styles.dart';
import 'package:lms/generated/l10n/app_localizations.dart';
import 'package:lms/app/controllers/language_controller.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/theme/theme_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        ),
        title: Text(
          l10n.settings,
          // 'Settings',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        // title: Text(
        //   l10n.settings,
        //   style: AppTextStyles.heading(size: 22),
        // ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(context, l10n.account),

            const SizedBox(height: 10),

            _settingsCard(context, [
              _navigationItem(
                context,
                icon: Icons.person_outline,
                title: l10n.editProfile,
                subtitle: l10n.updatePersonalInformation,
                onTap: () {
                  Get.toNamed(AppRoutes.editProfile);
                },
              ),

              _divider(context),

              _navigationItem(
                context,
                icon: Icons.lock_outline,
                title: l10n.changePassword,
                subtitle: l10n.updateYourAccountPassword,
                onTap: () {
                  Get.toNamed(AppRoutes.changePassword);
                },
              ),
            ]),

            const SizedBox(height: 25),

            _sectionTitle(context, l10n.appPreferences),

            const SizedBox(height: 10),

            _settingsCard(context, [
              // Dark Mode Switch.
              Obx(
                () => _switchItem(
                  context,
                  icon: themeController.isDarkMode.value
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  title: 'Dark Mode',
                  subtitle: themeController.isDarkMode.value
                      ? 'Dark theme is enabled'
                      : 'Light theme is enabled',
                  value: themeController.isDarkMode.value,
                  onChanged: themeController.setDarkMode,
                ),
              ),

              _divider(context),

              // Push Notifications Switch.
              Obx(
                () => _switchItem(
                  context,
                  icon: Icons.notifications_none_rounded,
                  title: l10n.pushNotifications,
                  subtitle: l10n.receiveCourseAndLearningUpdates,
                  value: controller.notificationsEnabled.value,
                  onChanged: controller.toggleNotifications,
                ),
              ),
              _divider(context),

              // Language Selection
              Obx(
                () {
                  final languageController =
                      Get.find<LanguageController>();

                  final selectedLanguage =
                      languageController.currentLanguage.value;

                  return _navigationItem(
                    icon: Icons.language_rounded,
                    title: l10n.language,
                    subtitle: selectedLanguage == 'ur'
                        ? l10n.urdu
                        : l10n.english,
                    onTap: () {
                      _showLanguageDialog(context, l10n);
                    },
                  );
                },
              ),
            ]),

            const SizedBox(height: 25),

            _sectionTitle(context, l10n.supportAndInformation),

            const SizedBox(height: 10),

            _settingsCard(context, [
              _navigationItem(
                context,
                icon: Icons.info_outline,
                title: l10n.aboutApp,
                subtitle: 'LMS v1.0.0',
                onTap: () {
                  Get.toNamed(AppRoutes.about);
                },
              ),
            ]),

            const SizedBox(height: 30),

            Center(
              child: Text(
                l10n.versionLabel,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Language Selection Dialog


  // Language Selection Dialog
  void _showLanguageDialog(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final languageController = Get.find<LanguageController>();

    Get.dialog(
      AlertDialog(
        title: Text(l10n.selectLanguage),
        content: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text(l10n.english),
                value: 'en',
                groupValue: languageController.currentLanguage.value,
                onChanged: (value) async {
                  if (value != null) {
                    await languageController.changeLanguage(value);
                    Get.back();
                  }
                },
              ),
              RadioListTile<String>(
                title: Text(l10n.urdu),
                value: 'ur',
                groupValue: languageController.currentLanguage.value,
                onChanged: (value) async {
                  if (value != null) {
                    await languageController.changeLanguage(value);
                    Get.back();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _settingsCard(BuildContext context, List<Widget> children) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline),
      ),
      child: Column(children: children),
    );
  }

  Widget _divider(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 55,
      endIndent: 15,
      color: Theme.of(context).dividerColor,
    );
  }

  Widget _navigationItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      leading: Icon(icon, color: iconColor, size: 23),
      title: Text(
        title,
        style: AppTextStyles.body(color: titleColor, weight: FontWeight.w600),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: colors.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }

  Widget _switchItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      leading: Icon(icon, color: AppColors.primary, size: 23),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: colors.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: theme.textTheme.bodySmall?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
      trailing: Switch.adaptive(
        value: value,
        activeTrackColor: colors.primary,
        onChanged: onChanged,
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lms/app/routes/app_routes.dart';

// import '../../../app/theme/app_colors.dart';
// import '../../../app/theme/app_text_styles.dart';
// import '../controllers/settings_controller.dart';

// class SettingsScreen extends GetView<SettingsController> {
//   const SettingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: Get.back,
//           icon: const Icon(
//             Icons.arrow_back_ios_new_rounded,
//             size: 20,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         title: Text('Settings', style: AppTextStyles.heading(size: 22)),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _sectionTitle('ACCOUNT'),
//             _settingsCard([
//               _navigationItem(
//                 icon: Icons.person_outline,
//                 title: 'Edit Profile',
//                 subtitle: 'Update your personal information',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.editProfile);
//                 },
//               ),
//               _divider(),
//               _navigationItem(
//                 icon: Icons.lock_outline,
//                 title: 'Change Password',
//                 subtitle: 'Update your account password',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.changePassword);
//                 },
//               ),
//             ]),

//             const SizedBox(height: 25),

//             _sectionTitle('APP PREFERENCES'),
//             _settingsCard([
//               Obx(
//                 () => _switchItem(
//                   icon: Icons.notifications_none_rounded,
//                   title: 'Push Notifications',
//                   subtitle: 'Receive course and learning updates',
//                   value: controller.notificationsEnabled.value,
//                   onChanged: controller.toggleNotifications,
//                 ),
//               ),
//               _divider(),
//             ]),

//             const SizedBox(height: 25),

//             _sectionTitle('SUPPORT & INFORMATION'),
//             _settingsCard([
//               // _navigationItem(
//               //   icon: Icons.privacy_tip_outlined,
//               //   title: 'Privacy Policy',
//               //   onTap: () => controller.showComingSoon('Privacy Policy'),
//               // ),
//               // _divider(),
//               // _navigationItem(
//               //   icon: Icons.description_outlined,
//               //   title: 'Terms & Conditions',
//               //   onTap: () => controller.showComingSoon('Terms & Conditions'),
//               // ),
//               // _divider(),
//               _navigationItem(
//                 icon: Icons.info_outline,
//                 title: 'About App',
//                 subtitle: 'LMS v1.0.0',
//                 onTap: () {
//                   Get.toNamed(AppRoutes.about);
//                 },
//               ),
//             ]),

//             const SizedBox(height: 30),

//             Center(
//               child: Text(
//                 'LMS • Version 1.0.0',
//                 style: AppTextStyles.body(size: 12),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _sectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 10),
//       child: Text(
//         title,
//         style: AppTextStyles.body(
//           size: 11,
//           weight: FontWeight.bold,
//           color: AppColors.textSecondary,
//         ),
//       ),
//     );
//   }

//   Widget _settingsCard(List<Widget> children) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(children: children),
//     );
//   }

//   Widget _divider() {
//     return const Divider(
//       height: 1,
//       thickness: 1,
//       indent: 55,
//       endIndent: 15,
//       color: AppColors.border,
//     );
//   }

//   Widget _navigationItem({
//     required IconData icon,
//     required String title,
//     String? subtitle,
//     required VoidCallback onTap,
//     Color iconColor = AppColors.primary,
//     Color titleColor = AppColors.textPrimary,
//   }) {
//     return ListTile(
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//       leading: Icon(icon, color: iconColor, size: 23),
//       title: Text(
//         title,
//         style: AppTextStyles.body(color: titleColor, weight: FontWeight.w600),
//       ),
//       subtitle: subtitle == null
//           ? null
//           : Text(subtitle, style: AppTextStyles.body(size: 12)),
//       trailing: const Icon(
//         Icons.chevron_right_rounded,
//         color: AppColors.textSecondary,
//       ),
//       onTap: onTap,
//     );
//   }

//   Widget _switchItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required bool value,
//     required ValueChanged<bool> onChanged,
//   }) {
//     return ListTile(
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//       leading: Icon(icon, color: AppColors.primary, size: 23),
//       title: Text(
//         title,
//         style: AppTextStyles.body(
//           color: AppColors.textPrimary,
//           weight: FontWeight.w600,
//         ),
//       ),
//       subtitle: Text(subtitle, style: AppTextStyles.body(size: 12)),
//       trailing: Switch.adaptive(
//         value: value,
//         activeTrackColor: AppColors.primary,
//         onChanged: onChanged,
//       ),
//     );
//   }
// }
