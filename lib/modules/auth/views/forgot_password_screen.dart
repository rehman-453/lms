
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';
import 'package:lms/generated/l10n/app_localizations.dart';

import '../controllers/forgot_password_controller.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ForgotPasswordController>();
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
                        onPressed: controller.backToLogin,
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerLeft,
                        tooltip: l10n.back,
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 35),
                      _buildLogo(context, l10n),
                      const SizedBox(height: 55),

                      Center(
                        child: Container(
                          height: 145,
                          width: 145,
                          decoration: BoxDecoration(
                            color: _primaryTint(context),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Icon(
                            Icons.mark_email_read_outlined,
                            size: 76,
                            color: colors.primary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 38),

                      Text(
                        l10n.verifyYourEmail,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: isTablet ? 32 : 28,
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        l10n.forgotPasswordDescription,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 15,
                          height: 1.5,
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: 32),

                      Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.emailAddress,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 10),

                            CustomTextField(
                              textFieldController: controller.emailController,
                              hintText: l10n.enterRegisteredEmail,
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: colors.onSurfaceVariant,
                                size: 21,
                              ),
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.email],
                              validator: controller.validateEmail,
                              onFieldSubmitted: (_) {
                                controller.verifyEmail();
                              },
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

                            const SizedBox(height: 25),

                            Obx(() {
                              final isLoading = controller.isLoading.value;

                              return SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : controller.verifyEmail,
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
                                              l10n.verifyEmail,
                                              style: theme.textTheme.bodyLarge
                                                  ?.copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: colors.onPrimary,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Icon(
                                              Icons.arrow_forward_rounded,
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

                      const SizedBox(height: 30),

                      Center(
                        child: TextButton.icon(
                          onPressed: controller.backToLogin,
                          icon: Icon(
                            Icons.arrow_back_rounded,
                            size: 17,
                            color: colors.primary,
                          ),
                          label: Text(
                            l10n.backToLogin,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ),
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
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lms/core/widgets/custom_text_field.dart';

// import '../controllers/forgot_password_controller.dart';

// class ForgotPasswordScreen extends StatelessWidget {
//   const ForgotPasswordScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ForgotPasswordController>();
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
//                         onPressed: controller.backToLogin,
//                         padding: EdgeInsets.zero,
//                         alignment: Alignment.centerLeft,
//                         tooltip: 'Back',
//                         icon: Icon(
//                           Icons.arrow_back_rounded,
//                           color: colors.onSurface,
//                         ),
//                       ),

//                       const SizedBox(height: 35),

//                       // Logo
//                       _buildLogo(context),

//                       const SizedBox(height: 55),

//                       // Email Verification Illustration
//                       Center(
//                         child: Container(
//                           height: 145,
//                           width: 145,
//                           decoration: BoxDecoration(
//                             color: _primaryTint(context),
//                             borderRadius: BorderRadius.circular(40),
//                           ),
//                           child: Icon(
//                             Icons.mark_email_read_outlined,
//                             size: 76,
//                             color: colors.primary,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 38),

//                       // Heading
//                       Text(
//                         'Verify Your Email',
//                         style: theme.textTheme.headlineMedium?.copyWith(
//                           fontSize: isTablet ? 32 : 28,
//                           fontWeight: FontWeight.w800,
//                           color: colors.onSurface,
//                         ),
//                       ),

//                       const SizedBox(height: 12),

//                       // Description
//                       Text(
//                         'Enter the email address associated with your '
//                         'account. We will verify it before allowing '
//                         'you to reset your password.',
//                         style: theme.textTheme.bodyLarge?.copyWith(
//                           fontSize: 15,
//                           height: 1.5,
//                           color: colors.onSurfaceVariant,
//                         ),
//                       ),

//                       const SizedBox(height: 32),

//                       // Email Verification Form
//                       Form(
//                         key: controller.formKey,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Email Label

//                             Text(
//                               'Email Address',
//                               style: theme.textTheme.bodyMedium?.copyWith(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w700,
//                                 color: colors.onSurface,
//                               ),
//                             ),

//                             const SizedBox(height: 10),

//                             // Email Field
//                             CustomTextField(
//                               textFieldController: controller.emailController,
//                               hintText: 'Enter your registered email',
//                               prefixIcon: Icon(
//                                 Icons.email_outlined,
//                                 color: colors.onSurfaceVariant,
//                                 size: 21,
//                               ),
//                               keyboardType: TextInputType.emailAddress,
//                               textInputAction: TextInputAction.done,
//                               autofillHints: const [AutofillHints.email],
//                               validator: controller.validateEmail,
//                               onFieldSubmitted: (_) {
//                                 controller.verifyEmail();
//                               },
//                               showBorder: true,
//                               fillColor: colors.surface,
//                               borderColor: colors.outline,
//                               textColor: colors.onSurface,
//                               fontSize: 14,
//                               contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 17,
//                               ),
//                             ),

//                             const SizedBox(height: 25),

//                             // Verify Email Button
//                             Obx(() {
//                               final isLoading = controller.isLoading.value;

//                               return SizedBox(
//                                 width: double.infinity,
//                                 height: 56,
//                                 child: ElevatedButton(
//                                   onPressed: isLoading
//                                       ? null
//                                       : controller.verifyEmail,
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
//                                               'Verify Email',
//                                               style: theme.textTheme.bodyLarge
//                                                   ?.copyWith(
//                                                     fontSize: 16,
//                                                     fontWeight: FontWeight.w700,
//                                                     color: colors.onPrimary,
//                                                   ),
//                                             ),
//                                             const SizedBox(width: 10),
//                                             Icon(
//                                               Icons.arrow_forward_rounded,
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

//                       const SizedBox(height: 30),

//                       // Back to Login
//                       Center(
//                         child: TextButton.icon(
//                           onPressed: controller.backToLogin,
//                           icon: Icon(
//                             Icons.arrow_back_rounded,
//                             size: 17,
//                             color: colors.primary,
//                           ),
//                           label: Text(
//                             'Back to Login',
//                             style: theme.textTheme.bodyMedium?.copyWith(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                               color: colors.primary,
//                             ),
//                           ),
//                         ),
//                       ),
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
// }
