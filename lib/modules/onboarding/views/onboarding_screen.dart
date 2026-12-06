
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                child: TextButton(
                  onPressed: controller.skip,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.onSurfaceVariant,
                  ),
                  child: Text(
                    l10n.skip,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),

            // Onboarding Slides
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                children: [
                  OnboardingPage(
                    icon: Icons.menu_book_rounded,
                    title: l10n.learnAnywhereAnytime,
                    description: l10n.learnAnywhereDescription,
                    accentColor: const Color(0xFF2F6BFF),
                  ),
                  OnboardingPage(
                    icon: Icons.workspace_premium_rounded,
                    title: l10n.learnFromExperts,
                    description: l10n.learnFromExpertsDescription,
                    accentColor: const Color(0xFF8B5CF6),
                  ),
                  OnboardingPage(
                    icon: Icons.insights_rounded,
                    title: l10n.trackYourProgress,
                    description: l10n.trackYourProgressDescription,
                    accentColor: const Color(0xFF20B486),
                  ),
                ],
              ),
            ),

            // Bottom Section
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 60 : 24,
                vertical: 20,
              ),
              child: Column(
                children: [
                  // Page Indicators
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(controller.totalPages, (index) {
                        final isActive =
                            controller.currentIndex.value == index;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isActive ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isActive
                                ? colors.primary
                                : colors.outlineVariant,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Continue / Get Started Button
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: controller.nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.currentIndex.value ==
                                      controller.totalPages - 1
                                  ? l10n.getStarted
                                  : l10n.continueButton,
                              style: theme.textTheme.bodyLarge?.copyWith(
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

                  const SizedBox(height: 12),

                  // Footer
                  Text(
                    l10n.learnPracticeGrow,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../controllers/onboarding_controller.dart';

// class OnboardingScreen extends StatelessWidget {
//   const OnboardingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(OnboardingController());
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;

//     final size = MediaQuery.sizeOf(context);
//     final isTablet = size.width >= 600;

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Skip Button
//             Align(
//               alignment: Alignment.centerRight,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 10,
//                 ),
//                 child: TextButton(
//                   onPressed: controller.skip,
//                   style: TextButton.styleFrom(
//                     foregroundColor: colors.onSurfaceVariant,
//                   ),
//                   child: Text(
//                     'Skip',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: colors.onSurfaceVariant,
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//             // Onboarding Slides
//             Expanded(
//               child: PageView(
//                 controller: controller.pageController,
//                 onPageChanged: controller.onPageChanged,
//                 children: const [
//                   OnboardingPage(
//                     icon: Icons.menu_book_rounded,
//                     title: 'Learn Anywhere,\nAnytime',
//                     description:
//                         'Access quality courses and build new skills '
//                         'from anywhere, at your own pace.',
//                     accentColor: Color(0xFF2F6BFF),
//                   ),
//                   OnboardingPage(
//                     icon: Icons.workspace_premium_rounded,
//                     title: 'Learn From\nExperts',
//                     description:
//                         'Explore professionally designed courses '
//                         'and learn from experienced instructors.',
//                     accentColor: Color(0xFF8B5CF6),
//                   ),
//                   OnboardingPage(
//                     icon: Icons.insights_rounded,
//                     title: 'Track Your\nProgress',
//                     description:
//                         'Stay motivated, track your achievements '
//                         'and complete your learning goals.',
//                     accentColor: Color(0xFF20B486),
//                   ),
//                 ],
//               ),
//             ),

//             // Bottom Section
//             Padding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: isTablet ? 60 : 24,
//                 vertical: 20,
//               ),
//               child: Column(
//                 children: [
//                   // Page Indicators
//                   Obx(
//                     () => Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: List.generate(controller.totalPages, (index) {
//                         final isActive = controller.currentIndex.value == index;

//                         return AnimatedContainer(
//                           duration: const Duration(milliseconds: 250),
//                           margin: const EdgeInsets.symmetric(horizontal: 4),
//                           width: isActive ? 28 : 8,
//                           height: 8,
//                           decoration: BoxDecoration(
//                             color: isActive
//                                 ? colors.primary
//                                 : colors.outlineVariant,
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                         );
//                       }),
//                     ),
//                   ),

//                   const SizedBox(height: 28),

//                   // Continue / Get Started Button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 58,
//                     child: Obx(
//                       () => ElevatedButton(
//                         onPressed: controller.nextPage,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: colors.primary,
//                           foregroundColor: colors.onPrimary,
//                           elevation: 0,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(18),
//                           ),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               controller.currentIndex.value ==
//                                       controller.totalPages - 1
//                                   ? 'Get Started'
//                                   : 'Continue',
//                               style: theme.textTheme.bodyLarge?.copyWith(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w700,
//                                 color: colors.onPrimary,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             Icon(
//                               Icons.arrow_forward_rounded,
//                               size: 20,
//                               color: colors.onPrimary,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 12),

//                   // Footer
//                   Text(
//                     'Learn • Practice • Grow',
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       fontSize: 12,
//                       color: colors.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Onboarding Page

class OnboardingPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;

  const OnboardingPage({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final screenWidth = MediaQuery.sizeOf(context).width;

    // Theme-aware illustration background
    final illustrationBackground = Color.alphaBlend(
      accentColor.withValues(alpha: isDark ? 0.20 : 0.10),
      colors.surface,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight;

        // Responsive Illustration Size
        final illustrationSize = availableHeight < 400
            ? 150.0
            : screenWidth >= 600
            ? 260.0
            : 220.0;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: availableHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Illustration Area
                  SizedBox(
                    height: illustrationSize + 30,
                    width: double.infinity,
                    child: Center(
                      child: SizedBox(
                        height: illustrationSize + 20,
                        width: illustrationSize + 20,
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            // Background Circle
                            Container(
                              height: illustrationSize,
                              width: illustrationSize,
                              decoration: BoxDecoration(
                                color: illustrationBackground,
                                shape: BoxShape.circle,
                              ),
                            ),

                            // Main Icon Card
                            Container(
                              height: illustrationSize * 0.58,
                              width: illustrationSize * 0.58,
                              decoration: BoxDecoration(
                                color: colors.surface,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: colors.outline.withValues(alpha: 0.65),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: isDark ? 0.18 : 0.06,
                                    ),
                                    blurRadius: 24,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Icon(
                                icon,
                                size: illustrationSize * 0.35,
                                color: accentColor,
                              ),
                            ),

                            // Top Right Floating Icon
                            Positioned(
                              top: 5,
                              right: 0,
                              child: FloatingIcon(
                                icon: Icons.lightbulb_rounded,
                                color: const Color(0xFFFFB547),
                              ),
                            ),

                            // Bottom Left Floating Icon
                            Positioned(
                              bottom: 0,
                              left: 0,
                              child: FloatingIcon(
                                icon: Icons.play_circle_fill_rounded,
                                color: colors.primary,
                              ),
                            ),

                            // Bottom Right Floating Icon
                            Positioned(
                              bottom: 15,
                              right: 0,
                              child: FloatingIcon(
                                icon: Icons.verified_rounded,
                                color: const Color(0xFF20B486),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Title
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontSize: screenWidth >= 600 ? 30 : 26,
                      fontWeight: FontWeight.w800,
                      color: colors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      description,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        height: 1.5,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Floating Icon

class FloatingIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const FloatingIcon({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outline.withValues(alpha: 0.65)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: isDark ? 0.18 : 0.12),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(icon, size: 25, color: color),
    );
  }
}
