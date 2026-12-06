
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';
import 'package:lms/generated/l10n/app_localizations.dart';

import '../controllers/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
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
                vertical: 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      _buildLogo(context, l10n),
                      const SizedBox(height: 40),

                      Text(
                        l10n.welcomeBack,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: isTablet ? 32 : 28,
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 10),

                      Text(
                        l10n.signInToContinue,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 15,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 32),

                      Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel(context, l10n.emailAddress),
                            const SizedBox(height: 10),

                            CustomTextField(
                              textFieldController: controller.emailController,
                              hintText: l10n.enterEmailAddress,
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: colors.onSurfaceVariant,
                                size: 21,
                              ),
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.email],
                              validator: controller.validateEmail,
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

                            const SizedBox(height: 22),
                            _buildLabel(context, l10n.password),
                            const SizedBox(height: 10),

                            Obx(
                              () => CustomTextField(
                                textFieldController:
                                    controller.passwordController,
                                hintText: l10n.enterPassword,
                                prefixIcon: Icon(
                                  Icons.lock_outline_rounded,
                                  color: colors.onSurfaceVariant,
                                  size: 21,
                                ),
                                isObscure:
                                    !controller.isPasswordVisible.value,
                                textInputAction: TextInputAction.done,
                                autofillHints: const [
                                  AutofillHints.password,
                                ],
                                validator: controller.validatePassword,
                                onFieldSubmitted: (_) {
                                  controller.login();
                                },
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

                            const SizedBox(height: 12),

                            Row(
                              children: [
                                Obx(
                                  () => Checkbox(
                                    value: controller.rememberMe.value,
                                    onChanged: controller.toggleRememberMe,
                                    activeColor: colors.primary,
                                    checkColor: colors.onPrimary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    side: BorderSide(color: colors.outline),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      controller.toggleRememberMe(
                                        !controller.rememberMe.value,
                                      );
                                    },
                                    behavior: HitTestBehavior.opaque,
                                    child: Text(
                                      l10n.rememberMe,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                        fontSize: 13,
                                        color: colors.onSurface,
                                      ),
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: controller.forgotPassword,
                                  style: TextButton.styleFrom(
                                    foregroundColor: colors.primary,
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    l10n.forgotPassword,
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: colors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            Obx(
                              () => SizedBox(
                                height: 56,
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: controller.isLoading.value
                                      ? null
                                      : controller.login,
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
                                  child: controller.isLoading.value
                                      ? SizedBox(
                                          height: 22,
                                          width: 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: colors.onPrimary,
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              l10n.login,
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
                              ),
                            ),

                            const SizedBox(height: 28),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    l10n.dontHaveAccount,
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(
                                      fontSize: 14,
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: controller.goToRegister,
                                  style: TextButton.styleFrom(
                                    foregroundColor: colors.primary,
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    l10n.signUp,
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: colors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Center(
                        child: Text(
                          l10n.termsAndPrivacy,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            height: 1.5,
                            color: colors.onSurfaceVariant,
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

// import '../controllers/login_controller.dart';

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<LoginController>();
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
//                 vertical: 24,
//               ),
//               child: Center(
//                 child: ConstrainedBox(
//                   constraints: const BoxConstraints(maxWidth: 480),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 12),

//                       // Logo
//                       _buildLogo(context),

//                       const SizedBox(height: 40),

//                       // Welcome Heading
//                       Text(
//                         'Welcome back! 👋',
//                         style: theme.textTheme.headlineMedium?.copyWith(
//                           fontSize: isTablet ? 32 : 28,
//                           fontWeight: FontWeight.w800,
//                           color: colors.onSurface,
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       Text(
//                         'Sign in to continue your learning journey.',
//                         style: theme.textTheme.bodyLarge?.copyWith(
//                           fontSize: 15,
//                           color: colors.onSurfaceVariant,
//                         ),
//                       ),

//                       const SizedBox(height: 32),

//                       // Login Form
//                       Form(
//                         key: controller.formKey,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Email Label
//                             _buildLabel(context, 'Email Address'),

//                             const SizedBox(height: 10),

//                             // Email Field
//                             CustomTextField(
//                               textFieldController: controller.emailController,
//                               hintText: 'Enter your email address',
//                               prefixIcon: Icon(
//                                 Icons.email_outlined,
//                                 color: colors.onSurfaceVariant,
//                                 size: 21,
//                               ),
//                               keyboardType: TextInputType.emailAddress,
//                               textInputAction: TextInputAction.next,
//                               autofillHints: const [AutofillHints.email],
//                               validator: controller.validateEmail,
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

//                             const SizedBox(height: 22),

//                             // Password Label
//                             _buildLabel(context, 'Password'),

//                             const SizedBox(height: 10),

//                             // Password Field
//                             Obx(
//                               () => CustomTextField(
//                                 textFieldController:
//                                     controller.passwordController,
//                                 hintText: 'Enter your password',
//                                 prefixIcon: Icon(
//                                   Icons.lock_outline_rounded,
//                                   color: colors.onSurfaceVariant,
//                                   size: 21,
//                                 ),
//                                 isObscure: !controller.isPasswordVisible.value,
//                                 textInputAction: TextInputAction.done,
//                                 autofillHints: const [AutofillHints.password],
//                                 validator: controller.validatePassword,
//                                 onFieldSubmitted: (_) {
//                                   controller.login();
//                                 },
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

//                             const SizedBox(height: 12),

//                             // Remember Me + Forgot Password
//                             Row(
//                               children: [
//                                 Obx(
//                                   () => Checkbox(
//                                     value: controller.rememberMe.value,
//                                     onChanged: controller.toggleRememberMe,
//                                     activeColor: colors.primary,
//                                     checkColor: colors.onPrimary,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(4),
//                                     ),
//                                     side: BorderSide(color: colors.outline),
//                                   ),
//                                 ),

//                                 Expanded(
//                                   child: GestureDetector(
//                                     // FIX: GestureDetector requires void Function()
//                                     onTap: () {
//                                       controller.toggleRememberMe(
//                                         !controller.rememberMe.value,
//                                       );
//                                     },
//                                     behavior: HitTestBehavior.opaque,
//                                     child: Text(
//                                       'Remember me',
//                                       style: theme.textTheme.bodyMedium
//                                           ?.copyWith(
//                                             fontSize: 13,
//                                             color: colors.onSurface,
//                                           ),
//                                     ),
//                                   ),
//                                 ),

//                                 TextButton(
//                                   onPressed: controller.forgotPassword,
//                                   style: TextButton.styleFrom(
//                                     foregroundColor: colors.primary,
//                                     padding: EdgeInsets.zero,
//                                     minimumSize: Size.zero,
//                                     tapTargetSize:
//                                         MaterialTapTargetSize.shrinkWrap,
//                                   ),
//                                   child: Text(
//                                     'Forgot Password?',
//                                     style: theme.textTheme.bodyMedium?.copyWith(
//                                       fontSize: 13,
//                                       fontWeight: FontWeight.w700,
//                                       color: colors.primary,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             const SizedBox(height: 24),

//                             // Login Button
//                             Obx(
//                               () => SizedBox(
//                                 height: 56,
//                                 width: double.infinity,
//                                 child: ElevatedButton(
//                                   onPressed: controller.isLoading.value
//                                       ? null
//                                       : controller.login,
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
//                                   child: controller.isLoading.value
//                                       ? SizedBox(
//                                           height: 22,
//                                           width: 22,
//                                           child: CircularProgressIndicator(
//                                             strokeWidth: 2.5,
//                                             color: colors.onPrimary,
//                                           ),
//                                         )
//                                       : Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.center,
//                                           children: [
//                                             Text(
//                                               'Login',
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
//                               ),
//                             ),

//                             const SizedBox(height: 28),

//                             // Register Link
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Flexible(
//                                   child: Text(
//                                     "Don't have an account? ",
//                                     style: theme.textTheme.bodyMedium?.copyWith(
//                                       fontSize: 14,
//                                       color: colors.onSurfaceVariant,
//                                     ),
//                                   ),
//                                 ),
//                                 TextButton(
//                                   onPressed: controller.goToRegister,
//                                   style: TextButton.styleFrom(
//                                     foregroundColor: colors.primary,
//                                     padding: EdgeInsets.zero,
//                                     minimumSize: Size.zero,
//                                     tapTargetSize:
//                                         MaterialTapTargetSize.shrinkWrap,
//                                   ),
//                                   child: Text(
//                                     'Sign Up',
//                                     style: theme.textTheme.bodyMedium?.copyWith(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w700,
//                                       color: colors.primary,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),

//                       const SizedBox(height: 24),

//                       // Footer
//                       Center(
//                         child: Text(
//                           'By continuing, you agree to our Terms & Privacy Policy.',
//                           textAlign: TextAlign.center,
//                           style: theme.textTheme.bodySmall?.copyWith(
//                             fontSize: 11,
//                             height: 1.5,
//                             color: colors.onSurfaceVariant,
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
