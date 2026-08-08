//
//
// /// My original design
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/core/widgets/confetti_particular.dart';
// // import 'package:riverpod_sm_practise/core/widgets/illustrationPainter.dart';
// import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/congratulation_screen_viewModel.dart';
//
//
// class CongratulationsScreen extends ConsumerStatefulWidget {
//   const CongratulationsScreen({super.key});
//
//   @override
//   ConsumerState<CongratulationsScreen> createState() =>
//       _CongratulationsScreenState();
// }
//
// class _CongratulationsScreenState extends ConsumerState<CongratulationsScreen> with TickerProviderStateMixin {
//
//   @override
//   Widget build(BuildContext context) {
//     final viewModel =
//         ref.watch(congratulationsProvider(this).notifier);
//     final state = ref.watch(congratulationsProvider(this));
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: SafeArea(
//         child: Stack(
//           children: [
//
//             /// Soft Background Glow
//             Positioned(
//               top: -120,
//               right: -80,
//               child: Container(
//                 width: 300,
//                 height: 300,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: AppColors.secondary.withOpacity(0.08),
//                 ),
//               ),
//             ),
//
//             Positioned(
//               bottom: -100,
//               left: -60,
//               child: Container(
//                 width: 260,
//                 height: 260,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: AppColors.primary.withOpacity(0.06),
//                 ),
//               ),
//             ),
//
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 28.w),
//               child: Column(
//                 children: [
//
//                  SizedBox(height: 80.h),
//
//                   /// Illustration Section
//                   Expanded(
//                     flex: 4,
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//
//                         /// Soft Halo Behind Illustration
//                         Container(
//                           width: 220.w,
//                           height: 220.w,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: Colors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: AppColors.primary.withOpacity(0.08),
//                                 blurRadius: 50,
//                                 spreadRadius: 10,
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         /// Brand Confetti
//                         ...List.generate(
//                           15,
//                               (index) => ConfettiParticle(
//                             index: index,
//                             controller: viewModel.confettiController,
//                           ),
//                         ),
//
//                         /// Illustration Animation
//                         FadeTransition(
//                           opacity: state.fadeAnimation,
//                           child: ScaleTransition(
//                             scale: state.scaleAnimation,
//                             child: SizedBox(
//                               width: 240.w,
//                               height: 240.h,
//
//                               child: Image.asset(
//                                 'assets/images/applogo.png', // 👈 your logo path here
//                                 fit: BoxFit.contain,
//                               ),
//
//                               // child: CustomPaint(
//                               //  painter: IllustrationPainter(),
//                               // ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   /// Text
//                   FadeTransition(
//                     opacity: state.fadeAnimation,
//                     child: Column(
//                       children: [
//
//                         Text(
//                           "Account Created",
//                           style: TextStyle(
//                             fontSize: 30.sp,
//                             fontWeight: FontWeight.w700,
//                             color: AppColors.dark,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//
//                         SizedBox(height: 16.h),
//
//                         Text(
//                           "Welcome to Onexhib.\nStart exploring exhibitions around you.",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 15.sp,
//                             color: AppColors.textLight,
//                             height: 1.6,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   SizedBox(height: 50.h),
//                   //
//                   // FadeTransition(
//                   //   opacity: state.fadeAnimation,
//                   //   child: PrimaryButton(
//                   //     text: "Explore Now",
//                   //     onPressed: () => context.push('/exhibition'),
//                   //   ),
//                   // ),
//
//                   SizedBox(height: 80.h),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/confetti_particular.dart';

import '../viewmodel/congratulation_screen_viewModel.dart';

class CongratulationsScreen extends ConsumerStatefulWidget {
  const CongratulationsScreen({super.key});

  @override
  ConsumerState<CongratulationsScreen> createState() =>
      _CongratulationsScreenState();
}

class _CongratulationsScreenState
    extends ConsumerState<CongratulationsScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final viewModel =
    ref.watch(congratulationsProvider(this).notifier);
    final state = ref.watch(congratulationsProvider(this));

    return Scaffold(
      backgroundColor: AppThemeColors.background,
      body: Stack(
        children: [
          /// Confetti particles
          ...List.generate(
            20,
                (i) => ConfettiParticle(
              index: i,
              controller: viewModel.confettiController,
            ),
          ),

          /// Scrollable body
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  /// ── Dark hero header ──
                  _HeroHeader(state: state),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),

                        /// ── Feature grid card ──
                        FadeTransition(
                          opacity: state.fadeAnimation,
                          child: const _FeatureGridCard(),
                        ),

                        SizedBox(height: 14.h),

                        /// ── Verification strip ──
                        FadeTransition(
                          opacity: state.fadeAnimation,
                          child: const _VerificationStrip(),
                        ),

                        SizedBox(height: 22.h),

                        /// ── Primary CTA ──
                        FadeTransition(
                          opacity: state.fadeAnimation,
                          child: _PrimaryCTA(
                            onTap: () => context.go('/exhibition'),
                          ),
                        ),

                        SizedBox(height: 12.h),

                        /// ── Secondary CTA ──
                        // FadeTransition(
                        //   opacity: state.fadeAnimation,
                        //   child: _SecondaryCTA(
                        //     onTap: () => context.go('/profile-setup'),
                        //   ),
                        // ),

                        SizedBox(height: 36.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// Hero Header  (dark navy background)
// ─────────────────────────────────────────────────────────

class _HeroHeader extends StatelessWidget {
  final dynamic state;
  const _HeroHeader({required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      padding: EdgeInsets.fromLTRB(
        24.w,
        36.h,
        24.w,
        36.h,
      ),
      decoration: BoxDecoration(
        color: AppThemeColors.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          /// Decorative top-right circle
          Positioned(
            top: -32,
            right: -32,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppThemeColors.gold.withOpacity(.1),
              ),
            ),
          ),

          /// Decorative bottom-left circle
          Positioned(
            bottom: -16,
            left: -24,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppThemeColors.sage.withOpacity(.1),
              ),
            ),
          ),

          Column(
            children: [
              /// Trophy badge
              FadeTransition(
                opacity: state.fadeAnimation,
                child: ScaleTransition(
                  scale: state.scaleAnimation,
                  child: const _TrophyBadge(),
                ),
              ),

              SizedBox(height: 20.h),

              /// Status pill
              FadeTransition(
                opacity: state.fadeAnimation,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppThemeColors.gold.withOpacity(.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppThemeColors.gold.withOpacity(.35),
                    ),
                  ),
                  child: Text(
                    'ACCOUNT ACTIVATED',
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                      color: AppThemeColors.goldLight,
                      letterSpacing: .9,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 14.h),

              /// Headline
              FadeTransition(
                opacity: state.fadeAnimation,
                child: Text(
                  "You're officially in!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              /// Sub-copy
              FadeTransition(
                opacity: state.fadeAnimation,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 13.sp,
                      height: 1.65,
                      color: Colors.white.withOpacity(.6),
                    ),
                    children: [
                      const TextSpan(text: 'Welcome to '),
                      TextSpan(
                        text: 'Onexhib',
                        style: TextStyle(
                          color: AppThemeColors.goldLight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const TextSpan(
                        text:
                        ' — your exhibitor profile is\nlive and ready to go.',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// Trophy badge with floating animation
// ─────────────────────────────────────────────────────────

class _TrophyBadge extends StatelessWidget {
  const _TrophyBadge();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(seconds: 3),
      tween: Tween(begin: -6.0, end: 6.0),
      curve: Curves.easeInOut,
      builder: (_, value, child) =>
          Transform.translate(offset: Offset(0, value), child: child),
      child: Container(
        width: 110,
        height: 110,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppThemeColors.gold,
              AppThemeColors.goldLight,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppThemeColors.gold.withOpacity(.22),
              blurRadius: 0,
              spreadRadius: 8,
            ),
            BoxShadow(
              color: AppThemeColors.gold.withOpacity(.3),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Icon(
          Icons.emoji_events_rounded,
          color: AppThemeColors.primary,
          size: 52.sp,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// Feature 2×2 grid card
// ─────────────────────────────────────────────────────────

class _FeatureGridCard extends StatelessWidget {
  const _FeatureGridCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppThemeColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppThemeColors.border),
        boxShadow: [
          BoxShadow(
            color: AppThemeColors.primary.withOpacity(.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Card header row
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppThemeColors.gold.withOpacity(.12),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(
                    Icons.workspace_premium_rounded,
                    color: AppThemeColors.gold,
                    size: 18,
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "What's unlocked for you",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: AppThemeColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Full access — no restrictions',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppThemeColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Divider(height: 1, color: AppThemeColors.border),

          /// 2 × 2 feature cells
          Row(
            children: [
              Expanded(
                child: _FeatureCell(
                  icon: Icons.calendar_month_outlined,
                  title: 'Discover',
                  subtitle: 'Browse live exhibitions',
                  iconColor: AppThemeColors.primaryLight,
                  bgColor: AppThemeColors.primary.withOpacity(.06),
                  rightBorder: true,
                  bottomBorder: true,
                ),
              ),
              Expanded(
                child: _FeatureCell(
                  icon: Icons.people_alt_outlined,
                  title: 'Network',
                  subtitle: 'Connect with peers',
                  iconColor: AppThemeColors.sage,
                  bgColor: AppThemeColors.sage.withOpacity(.09),
                  rightBorder: false,
                  bottomBorder: true,
                ),
              ),
            ],
          ),
          Row(
            children: [

              Expanded(
                child: _FeatureCell(
                  icon: Icons.star_outline_rounded,
                  title: 'Showcase',
                  subtitle: 'Your featured booth',
                  iconColor: AppThemeColors.gold,
                  bgColor: AppThemeColors.gold.withOpacity(.1),
                  rightBorder: false,
                  bottomBorder: false,
                ),
              ),
              Expanded(
                child: _FeatureCell(
                  icon: Icons.trending_up_rounded,
                  title: 'Grow',
                  subtitle: 'Track your reach',
                  iconColor: AppThemeColors.accent,
                  bgColor: AppThemeColors.accent.withOpacity(.09),
                  rightBorder: true,
                  bottomBorder: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCell extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color bgColor;
  final bool rightBorder;
  final bool bottomBorder;

  const _FeatureCell({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.bgColor,
    required this.rightBorder,
    required this.bottomBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        border: Border(
          right: rightBorder
              ? BorderSide(color: AppThemeColors.border)
              : BorderSide.none,
          bottom: bottomBorder
              ? BorderSide(color: AppThemeColors.border)
              : BorderSide.none,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: iconColor, size: 17),
          ),
          SizedBox(height: 10.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
              color: AppThemeColors.textPrimary,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppThemeColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// Verification strip  (sage green tint)
// ─────────────────────────────────────────────────────────

class _VerificationStrip extends StatelessWidget {
  const _VerificationStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppThemeColors.sage.withOpacity(.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppThemeColors.sage.withOpacity(.22),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppThemeColors.sage.withOpacity(.14),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle_outline_rounded,
              color: AppThemeColors.sage,
              size: 20,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile verified',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: AppThemeColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Your account is active and ready to use',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppThemeColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// Primary CTA  (solid navy)
// ─────────────────────────────────────────────────────────

class _PrimaryCTA extends StatelessWidget {
  final VoidCallback onTap;
  const _PrimaryCTA({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          color: AppThemeColors.primary,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppThemeColors.primary.withOpacity(.28),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.grid_view_rounded,
              color: Colors.white,
              size: 20,
            ),
            SizedBox(width: 8.w),
            Text(
              'Explore Exhibitions',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: .2,
              ),
            ),
            SizedBox(width: 6.w),
            const Icon(
              Icons.arrow_forward_rounded,
              color: Colors.white,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// Secondary CTA  (ghost / outline)
// ─────────────────────────────────────────────────────────

// class _SecondaryCTA extends StatelessWidget {
//   final VoidCallback onTap;
//   const _SecondaryCTA({required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: EdgeInsets.symmetric(vertical: 14.h),
//         decoration: BoxDecoration(
//           color: Colors.transparent,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppThemeColors.border, width: 1.2),
//         ),
//         child: Center(
//           child: Text(
//             'Set up my profile first',
//             style: TextStyle(
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w500,
//               color: AppThemeColors.textSecondary,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }