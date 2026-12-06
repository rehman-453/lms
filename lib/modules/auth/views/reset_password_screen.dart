
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';
import 'package:lms/generated/l10n/app_localizations.dart';

import '../controllers/reset_password_controller.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ResetPasswordController>();
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 600;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 32 : 24,
                vertical: 20,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: controller.backToVerifyEmail,
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerLeft,
                        tooltip: l10n.back,
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 30),
                      _buildLogo(context, l10n),
                      const SizedBox(height: 42),

                      Center(
                        child: Container(
                          height: 125,
                          width: 125,
                          decoration: BoxDecoration(
                            color: _primaryTint(context),
                            borderRadius: BorderRadius.circular(36),
                          ),
                          child: Icon(
                            Icons.lock_reset_rounded,
                            size: 68,
                            color: colors.primary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      Text(
                        l10n.resetPassword,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: isTablet ? 32 : 28,
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        l10n.resetPasswordDescription,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 15,
                          height: 1.5,
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: 28),

                      Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel(context, l10n.emailAddress),
                            const SizedBox(height: 9),

                            CustomTextField(
                              textFieldController: controller.emailController,
                              hintText: l10n.verifiedEmailAddress,
                              readOnly: true,
                              keyboardType: TextInputType.emailAddress,
                              validator: controller.validateEmail,
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: colors.onSurfaceVariant,
                                size: 21,
                              ),
                              showBorder: true,
                              fillColor: colors.surfaceContainerHighest,
                              borderColor: colors.outline,
                              textColor: colors.onSurface,
                              fontSize: 14,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 17,
                              ),
                            ),

                            const SizedBox(height: 20),
                            _buildLabel(context, l10n.newPassword),
                            const SizedBox(height: 9),

                            Obx(
                              () => CustomTextField(
                                textFieldController:
                                    controller.passwordController,
                                isObscure:
                                    !controller.isPasswordVisible.value,
                                textInputAction: TextInputAction.next,
                                validator: controller.validatePassword,
                                hintText: l10n.enterNewPassword,
                                prefixIcon: Icon(
                                  Icons.lock_outline_rounded,
                                  color: colors.onSurfaceVariant,
                                  size: 21,
                                ),
                                suffixIcon: IconButton(
                                  onPressed:
                                      controller.togglePasswordVisibility,
                                  tooltip:
                                      controller.isPasswordVisible.value
                                          ? l10n.hidePassword
                                          : l10n.showPassword,
                                  icon: Icon(
                                    controller.isPasswordVisible.value
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: colors.onSurfaceVariant,
                                    size: 20,
                                  ),
                                ),
                                showBorder: true,
                                fillColor: colors.surface,
                                borderColor: colors.outline,
                                textColor: colors.onSurface,
                                fontSize: 14,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 17,
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),
                            _buildLabel(context, l10n.confirmPassword),
                            const SizedBox(height: 9),

                            Obx(
                              () => CustomTextField(
                                textFieldController:
                                    controller.confirmPasswordController,
                                isObscure: !controller
                                    .isConfirmPasswordVisible.value,
                                textInputAction: TextInputAction.done,
                                validator:
                                    controller.validateConfirmPassword,
                                onFieldSubmitted: (_) {
                                  controller.resetPassword();
                                },
                                hintText: l10n.confirmNewPassword,
                                prefixIcon: Icon(
                                  Icons.lock_outline_rounded,
                                  color: colors.onSurfaceVariant,
                                  size: 21,
                                ),
                                suffixIcon: IconButton(
                                  onPressed: controller
                                      .toggleConfirmPasswordVisibility,
                                  tooltip: controller
                                          .isConfirmPasswordVisible.value
                                      ? l10n.hidePassword
                                      : l10n.showPassword,
                                  icon: Icon(
                                    controller.isConfirmPasswordVisible.value
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: colors.onSurfaceVariant,
                                    size: 20,
                                  ),
                                ),
                                showBorder: true,
                                fillColor: colors.surface,
                                borderColor: colors.outline,
                                textColor: colors.onSurface,
                                fontSize: 14,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 17,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  size: 16,
                                  color: colors.onSurfaceVariant,
                                ),
                                const SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    l10n.passwordRequirement,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontSize: 12,
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 28),

                            Obx(() {
                              final isLoading = controller.isLoading.value;

                              return SizedBox(
                                height: 56,
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : controller.resetPassword,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: colors.primary,
                                    foregroundColor: colors.onPrimary,
                                    disabledBackgroundColor: colors.primary
                                        .withValues(alpha: 0.55),
                                    disabledForegroundColor: colors.onPrimary
                                        .withValues(alpha: 0.75),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: isLoading
                                      ? SizedBox(
                                          height: 22,
                                          width: 22,
                                          child: CircularProgressIndicator(
                                            color: colors.onPrimary,
                                            strokeWidth: 2.5,
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              l10n.resetPassword,
                                              style: theme.textTheme.bodyLarge
                                                  ?.copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: colors.onPrimary,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Icon(
                                              Icons
                                                  .check_circle_outline_rounded,
                                              size: 20,
                                              color: colors.onPrimary,
                                            ),
                                          ],
                                        ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      Center(
                        child: TextButton(
                          onPressed: controller.backToVerifyEmail,
                          style: TextButton.styleFrom(
                            foregroundColor: colors.primary,
                          ),
                          child: Text(
                            l10n.backToEmailVerification,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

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

  Widget _buildLogo(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colors.primary,
                Color.lerp(colors.primary, colors.secondary, 0.25) ??
                    colors.primary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(Icons.school_rounded, color: colors.onPrimary, size: 26),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LMS',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
              ),
            ),
            Text(
              l10n.learnPracticeGrow,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
                color: colors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: colors.onSurface,
      ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lms/core/widgets/custom_text_field.dart';

// import '../controllers/reset_password_controller.dart';

// class ResetPasswordScreen extends StatelessWidget {
//   const ResetPasswordScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ResetPasswordController>();
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             final isTablet = constraints.maxWidth >= 600;

//             return SingleChildScrollView(
//               padding: EdgeInsets.symmetric(
//                 horizontal: isTablet ? 32 : 24,
//                 vertical: 20,
//               ),
//               child: Center(
//                 child: ConstrainedBox(
//                   constraints: const BoxConstraints(maxWidth: 480),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Back Button

//                       IconButton(
//                         onPressed: controller.backToVerifyEmail,
//                         padding: EdgeInsets.zero,
//                         alignment: Alignment.centerLeft,
//                         tooltip: 'Back',
//                         icon: Icon(
//                           Icons.arrow_back_rounded,
//                           color: colors.onSurface,
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       // Logo
//                       _buildLogo(context),

//                       const SizedBox(height: 42),

//                       // Reset Password Illustration
//                       Center(
//                         child: Container(
//                           height: 125,
//                           width: 125,
//                           decoration: BoxDecoration(
//                             color: _primaryTint(context),
//                             borderRadius: BorderRadius.circular(36),
//                           ),
//                           child: Icon(
//                             Icons.lock_reset_rounded,
//                             size: 68,
//                             color: colors.primary,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 32),

//                       // Heading
//                       Text(
//                         'Reset Password',
//                         style: theme.textTheme.headlineMedium?.copyWith(
//                           fontSize: isTablet ? 32 : 28,
//                           fontWeight: FontWeight.w800,
//                           color: colors.onSurface,
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       // Description
//                       Text(
//                         'Your email has been verified. Create a new '
//                         'password for your account.',
//                         style: theme.textTheme.bodyLarge?.copyWith(
//                           fontSize: 15,
//                           height: 1.5,
//                           color: colors.onSurfaceVariant,
//                         ),
//                       ),

//                       const SizedBox(height: 28),

//                       // Reset Password Form
//                       Form(
//                         key: controller.formKey,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Email Label

//                             _buildLabel(context, 'Email Address'),

//                             const SizedBox(height: 9),

//                             // Verified Email Field
//                             CustomTextField(
//                               textFieldController: controller.emailController,
//                               hintText: 'Verified email address',
//                               readOnly: true,
//                               keyboardType: TextInputType.emailAddress,
//                               validator: controller.validateEmail,
//                               prefixIcon: Icon(
//                                 Icons.email_outlined,
//                                 color: colors.onSurfaceVariant,
//                                 size: 21,
//                               ),
//                               showBorder: true,
//                               fillColor: colors.surfaceContainerHighest,
//                               borderColor: colors.outline,
//                               textColor: colors.onSurface,
//                               fontSize: 14,
//                               contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 17,
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // New Password Label
//                             _buildLabel(context, 'New Password'),

//                             const SizedBox(height: 9),

//                             // New Password Field
//                             Obx(
//                               () => CustomTextField(
//                                 textFieldController:
//                                     controller.passwordController,
//                                 isObscure: !controller.isPasswordVisible.value,
//                                 textInputAction: TextInputAction.next,
//                                 validator: controller.validatePassword,
//                                 hintText: 'Enter new password',
//                                 prefixIcon: Icon(
//                                   Icons.lock_outline_rounded,
//                                   color: colors.onSurfaceVariant,
//                                   size: 21,
//                                 ),
//                                 suffixIcon: IconButton(
//                                   onPressed:
//                                       controller.togglePasswordVisibility,
//                                   tooltip: controller.isPasswordVisible.value
//                                       ? 'Hide password'
//                                       : 'Show password',
//                                   icon: Icon(
//                                     controller.isPasswordVisible.value
//                                         ? Icons.visibility_off_outlined
//                                         : Icons.visibility_outlined,
//                                     color: colors.onSurfaceVariant,
//                                     size: 20,
//                                   ),
//                                 ),
//                                 showBorder: true,
//                                 fillColor: colors.surface,
//                                 borderColor: colors.outline,
//                                 textColor: colors.onSurface,
//                                 fontSize: 14,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 17,
//                                 ),
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // Confirm Password Label
//                             _buildLabel(context, 'Confirm Password'),

//                             const SizedBox(height: 9),

//                             // Confirm Password Field
//                             Obx(
//                               () => CustomTextField(
//                                 textFieldController:
//                                     controller.confirmPasswordController,
//                                 isObscure:
//                                     !controller.isConfirmPasswordVisible.value,
//                                 textInputAction: TextInputAction.done,
//                                 validator: controller.validateConfirmPassword,
//                                 onFieldSubmitted: (_) {
//                                   controller.resetPassword();
//                                 },
//                                 hintText: 'Confirm your new password',
//                                 prefixIcon: Icon(
//                                   Icons.lock_outline_rounded,
//                                   color: colors.onSurfaceVariant,
//                                   size: 21,
//                                 ),
//                                 suffixIcon: IconButton(
//                                   onPressed: controller
//                                       .toggleConfirmPasswordVisibility,
//                                   tooltip:
//                                       controller.isConfirmPasswordVisible.value
//                                       ? 'Hide password'
//                                       : 'Show password',
//                                   icon: Icon(
//                                     controller.isConfirmPasswordVisible.value
//                                         ? Icons.visibility_off_outlined
//                                         : Icons.visibility_outlined,
//                                     color: colors.onSurfaceVariant,
//                                     size: 20,
//                                   ),
//                                 ),
//                                 showBorder: true,
//                                 fillColor: colors.surface,
//                                 borderColor: colors.outline,
//                                 textColor: colors.onSurface,
//                                 fontSize: 14,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 17,
//                                 ),
//                               ),
//                             ),

//                             const SizedBox(height: 12),

//                             // Password Requirement
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Icon(
//                                   Icons.info_outline_rounded,
//                                   size: 16,
//                                   color: colors.onSurfaceVariant,
//                                 ),
//                                 const SizedBox(width: 7),
//                                 Expanded(
//                                   child: Text(
//                                     'Password must contain at least 8 characters.',
//                                     style: theme.textTheme.bodySmall?.copyWith(
//                                       fontSize: 12,
//                                       color: colors.onSurfaceVariant,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 28),

//                             // Reset Password Button
//                             Obx(() {
//                               final isLoading = controller.isLoading.value;

//                               return SizedBox(
//                                 height: 56,
//                                 width: double.infinity,
//                                 child: ElevatedButton(
//                                   onPressed: isLoading
//                                       ? null
//                                       : controller.resetPassword,
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: colors.primary,
//                                     foregroundColor: colors.onPrimary,
//                                     disabledBackgroundColor: colors.primary
//                                         .withValues(alpha: 0.55),
//                                     disabledForegroundColor: colors.onPrimary
//                                         .withValues(alpha: 0.75),
//                                     elevation: 0,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                     ),
//                                   ),
//                                   child: isLoading
//                                       ? SizedBox(
//                                           height: 22,
//                                           width: 22,
//                                           child: CircularProgressIndicator(
//                                             color: colors.onPrimary,
//                                             strokeWidth: 2.5,
//                                           ),
//                                         )
//                                       : Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.center,
//                                           children: [
//                                             Text(
//                                               'Reset Password',
//                                               style: theme.textTheme.bodyLarge
//                                                   ?.copyWith(
//                                                     fontSize: 16,
//                                                     fontWeight: FontWeight.w700,
//                                                     color: colors.onPrimary,
//                                                   ),
//                                             ),
//                                             const SizedBox(width: 10),
//                                             Icon(
//                                               Icons
//                                                   .check_circle_outline_rounded,
//                                               size: 20,
//                                               color: colors.onPrimary,
//                                             ),
//                                           ],
//                                         ),
//                                 ),
//                               );
//                             }),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 28),

//                       // Back to Email Verification
//                       Center(
//                         child: TextButton(
//                           onPressed: controller.backToVerifyEmail,
//                           style: TextButton.styleFrom(
//                             foregroundColor: colors.primary,
//                           ),
//                           child: Text(
//                             'Back to Email Verification',
//                             style: theme.textTheme.bodyMedium?.copyWith(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w700,
//                               color: colors.primary,
//                             ),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 12),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // Theme-aware Primary Tint

//   Color _primaryTint(BuildContext context) {
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;

//     return Color.alphaBlend(
//       colors.primary.withValues(
//         alpha: theme.brightness == Brightness.dark ? 0.22 : 0.10,
//       ),
//       colors.surface,
//     );
//   }

//   // Logo

//   Widget _buildLogo(BuildContext context) {
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;

//     return Row(
//       children: [
//         Container(
//           height: 48,
//           width: 48,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 colors.primary,
//                 Color.lerp(colors.primary, colors.secondary, 0.25) ??
//                     colors.primary,
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(14),
//           ),
//           child: Icon(Icons.school_rounded, color: colors.onPrimary, size: 26),
//         ),

//         const SizedBox(width: 12),

//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'LMS',
//               style: theme.textTheme.titleLarge?.copyWith(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w800,
//                 color: colors.onSurface,
//               ),
//             ),
//             Text(
//               'LEARN • PRACTICE • GROW',
//               style: theme.textTheme.bodySmall?.copyWith(
//                 fontSize: 9,
//                 fontWeight: FontWeight.w800,
//                 letterSpacing: 0.5,
//                 color: colors.primary,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   // Field Label

//   Widget _buildLabel(BuildContext context, String text) {
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;

//     return Text(
//       text,
//       style: theme.textTheme.bodyMedium?.copyWith(
//         fontSize: 14,
//         fontWeight: FontWeight.w700,
//         color: colors.onSurface,
//       ),
//     );
//   }
// }
