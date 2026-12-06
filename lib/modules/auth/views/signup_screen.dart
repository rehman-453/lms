
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms/core/widgets/custom_text_field.dart';
import 'package:lms/generated/l10n/app_localizations.dart';

import '../controllers/signup_controller.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SignupController>();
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
                        onPressed: controller.goToLogin,
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          color: colors.onSurface,
                        ),
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerLeft,
                        tooltip: l10n.backToLogin,
                      ),

                      const SizedBox(height: 16),

                      _buildLogo(context, l10n),

                      const SizedBox(height: 32),

                      Text(
                        l10n.createAccount,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: isTablet ? 32 : 28,
                          fontWeight: FontWeight.w800,
                          color: colors.onSurface,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        l10n.joinLearningJourney,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 15,
                          color: colors.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: 30),

                      Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Full Name
                            _buildLabel(context, l10n.fullName),

                            const SizedBox(height: 9),

                            CustomTextField(
                              textFieldController: controller.nameController,
                              hintText: l10n.enterFullName,
                              textCapitalization: TextCapitalization.words,
                              keyboardType: TextInputType.name,
                              textInputAction: TextInputAction.next,
                              validator: controller.validateName,
                              prefixIcon: Icon(
                                Icons.person_outline_rounded,
                                color: colors.onSurfaceVariant,
                                size: 21,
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

                            const SizedBox(height: 20),

                            // Email Address
                            _buildLabel(context, l10n.emailAddress),

                            const SizedBox(height: 9),

                            CustomTextField(
                              textFieldController: controller.emailController,
                              hintText: l10n.enterEmailAddress,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.email],
                              validator: controller.validateEmail,
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: colors.onSurfaceVariant,
                                size: 21,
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

                            const SizedBox(height: 20),

                            // Password
                            _buildLabel(context, l10n.password),

                            const SizedBox(height: 9),

                            Obx(
                              () => CustomTextField(
                                textFieldController:
                                    controller.passwordController,
                                hintText: l10n.createPassword,
                                isObscure:
                                    !controller.isPasswordVisible.value,
                                textInputAction: TextInputAction.next,
                                autofillHints: const [
                                  AutofillHints.newPassword,
                                ],
                                validator: controller.validatePassword,
                                prefixIcon: Icon(
                                  Icons.lock_outline_rounded,
                                  color: colors.onSurfaceVariant,
                                  size: 21,
                                ),
                                suffixIcon: IconButton(
                                  onPressed:
                                      controller.togglePasswordVisibility,
                                  tooltip: controller.isPasswordVisible.value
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

                            // Confirm Password
                            _buildLabel(context, l10n.confirmPassword),

                            const SizedBox(height: 9),

                            Obx(
                              () => CustomTextField(
                                textFieldController:
                                    controller.confirmPasswordController,
                                hintText: l10n.reenterPassword,
                                isObscure: !controller
                                    .isConfirmPasswordVisible.value,
                                textInputAction: TextInputAction.done,
                                autofillHints: const [
                                  AutofillHints.newPassword,
                                ],
                                validator:
                                    controller.validateConfirmPassword,
                                onFieldSubmitted: (_) {
                                  controller.signup();
                                },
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

                            const SizedBox(height: 16),

                            // Terms and Conditions
                            Obx(
                              () => CheckboxListTile(
                                value: controller.agreeToTerms.value,
                                onChanged: controller.toggleTerms,
                                activeColor: colors.primary,
                                checkColor: colors.onPrimary,
                                side: BorderSide(color: colors.outline),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                visualDensity: VisualDensity.compact,
                                title: Text.rich(
                                  TextSpan(
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 13,
                                      color: colors.onSurfaceVariant,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: l10n.iAgreeToThe,
                                      ),
                                      TextSpan(
                                        text: l10n.termsAndConditions,
                                        style: TextStyle(
                                          color: colors.primary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      TextSpan(
                                        text: l10n.and,
                                      ),
                                      TextSpan(
                                        text: l10n.privacyPolicy,
                                        style: TextStyle(
                                          color: colors.primary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Create Account Button
                            Obx(() {
                              final isLoading = controller.isLoading.value;

                              return SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : controller.signup,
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
                                              l10n.createAccount,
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

                            const SizedBox(height: 28),

                            // Login Link
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    l10n.alreadyHaveAccount,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 14,
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: controller.goToLogin,
                                  style: TextButton.styleFrom(
                                    foregroundColor: colors.primary,
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    l10n.login,
                                    style: theme.textTheme.bodyMedium?.copyWith(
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

                      // Footer
                      Center(
                        child: Text(
                          l10n.learnPracticeGrow,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 12,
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
          child: Icon(
            Icons.school_rounded,
            color: colors.onPrimary,
            size: 26,
          ),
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

// import '../controllers/signup_controller.dart';

// class SignupScreen extends StatelessWidget {
//   const SignupScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<SignupController>();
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
//                         onPressed: controller.goToLogin,
//                         icon: Icon(
//                           Icons.arrow_back_rounded,
//                           color: colors.onSurface,
//                         ),
//                         padding: EdgeInsets.zero,
//                         alignment: Alignment.centerLeft,
//                         tooltip: 'Back to Login',
//                       ),

//                       const SizedBox(height: 16),

//                       // Logo
//                       _buildLogo(context),

//                       const SizedBox(height: 32),

//                       // Heading
//                       Text(
//                         'Create Account',
//                         style: theme.textTheme.headlineMedium?.copyWith(
//                           fontSize: isTablet ? 32 : 28,
//                           fontWeight: FontWeight.w800,
//                           color: colors.onSurface,
//                         ),
//                       ),

//                       const SizedBox(height: 10),

//                       Text(
//                         'Join us and start your learning journey today.',
//                         style: theme.textTheme.bodyLarge?.copyWith(
//                           fontSize: 15,
//                           color: colors.onSurfaceVariant,
//                         ),
//                       ),

//                       const SizedBox(height: 30),

//                       // Signup Form
//                       Form(
//                         key: controller.formKey,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Full Name

//                             _buildLabel(context, 'Full Name'),

//                             const SizedBox(height: 9),

//                             CustomTextField(
//                               textFieldController: controller.nameController,
//                               hintText: 'Enter your full name',
//                               textCapitalization: TextCapitalization.words,
//                               keyboardType: TextInputType.name,
//                               textInputAction: TextInputAction.next,
//                               validator: controller.validateName,
//                               prefixIcon: Icon(
//                                 Icons.person_outline_rounded,
//                                 color: colors.onSurfaceVariant,
//                                 size: 21,
//                               ),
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

//                             const SizedBox(height: 20),

//                             // Email Address
//                             _buildLabel(context, 'Email Address'),

//                             const SizedBox(height: 9),

//                             CustomTextField(
//                               textFieldController: controller.emailController,
//                               hintText: 'Enter your email address',
//                               keyboardType: TextInputType.emailAddress,
//                               textInputAction: TextInputAction.next,
//                               autofillHints: const [AutofillHints.email],
//                               validator: controller.validateEmail,
//                               prefixIcon: Icon(
//                                 Icons.email_outlined,
//                                 color: colors.onSurfaceVariant,
//                                 size: 21,
//                               ),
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

//                             const SizedBox(height: 20),

//                             // Password
//                             _buildLabel(context, 'Password'),

//                             const SizedBox(height: 9),

//                             Obx(
//                               () => CustomTextField(
//                                 textFieldController:
//                                     controller.passwordController,
//                                 hintText: 'Create a password',
//                                 isObscure: !controller.isPasswordVisible.value,
//                                 textInputAction: TextInputAction.next,
//                                 autofillHints: const [
//                                   AutofillHints.newPassword,
//                                 ],
//                                 validator: controller.validatePassword,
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

//                             // Confirm Password
//                             _buildLabel(context, 'Confirm Password'),

//                             const SizedBox(height: 9),

//                             Obx(
//                               () => CustomTextField(
//                                 textFieldController:
//                                     controller.confirmPasswordController,
//                                 hintText: 'Re-enter your password',
//                                 isObscure:
//                                     !controller.isConfirmPasswordVisible.value,
//                                 textInputAction: TextInputAction.done,
//                                 autofillHints: const [
//                                   AutofillHints.newPassword,
//                                 ],
//                                 validator: controller.validateConfirmPassword,
//                                 onFieldSubmitted: (_) {
//                                   controller.signup();
//                                 },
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

//                             const SizedBox(height: 16),

//                             // Terms and Conditions
//                             Obx(
//                               () => CheckboxListTile(
//                                 value: controller.agreeToTerms.value,
//                                 onChanged: controller.toggleTerms,
//                                 activeColor: colors.primary,
//                                 checkColor: colors.onPrimary,
//                                 side: BorderSide(color: colors.outline),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                 ),
//                                 controlAffinity:
//                                     ListTileControlAffinity.leading,
//                                 contentPadding: EdgeInsets.zero,
//                                 dense: true,
//                                 visualDensity: VisualDensity.compact,
//                                 title: Text.rich(
//                                   TextSpan(
//                                     style: theme.textTheme.bodyMedium?.copyWith(
//                                       fontSize: 13,
//                                       color: colors.onSurfaceVariant,
//                                     ),
//                                     children: [
//                                       const TextSpan(text: 'I agree to the '),
//                                       TextSpan(
//                                         text: 'Terms & Conditions',
//                                         style: TextStyle(
//                                           color: colors.primary,
//                                           fontWeight: FontWeight.w700,
//                                         ),
//                                       ),
//                                       const TextSpan(text: ' and '),
//                                       TextSpan(
//                                         text: 'Privacy Policy',
//                                         style: TextStyle(
//                                           color: colors.primary,
//                                           fontWeight: FontWeight.w700,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),

//                             const SizedBox(height: 20),

//                             // Create Account Button
//                             Obx(() {
//                               final isLoading = controller.isLoading.value;

//                               return SizedBox(
//                                 width: double.infinity,
//                                 height: 56,
//                                 child: ElevatedButton(
//                                   onPressed: isLoading
//                                       ? null
//                                       : controller.signup,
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
//                                               'Create Account',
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

//                             const SizedBox(height: 28),

//                             // Login Link
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Flexible(
//                                   child: Text(
//                                     'Already have an account? ',
//                                     style: theme.textTheme.bodyMedium?.copyWith(
//                                       fontSize: 14,
//                                       color: colors.onSurfaceVariant,
//                                     ),
//                                   ),
//                                 ),
//                                 TextButton(
//                                   onPressed: controller.goToLogin,
//                                   style: TextButton.styleFrom(
//                                     foregroundColor: colors.primary,
//                                     padding: EdgeInsets.zero,
//                                     minimumSize: Size.zero,
//                                     tapTargetSize:
//                                         MaterialTapTargetSize.shrinkWrap,
//                                   ),
//                                   child: Text(
//                                     'Login',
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
//                           'Learn • Practice • Grow',
//                           style: theme.textTheme.bodySmall?.copyWith(
//                             fontSize: 12,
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
