

///// Blue theme Code

//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import '../../../core/theme/app_colors.dart';
//
// class WelcomeScreen extends StatelessWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//
//           /// Background with Centered Logo
//           // Positioned.fill(
//           //   child: Container(
//           //    // color: AppColors.background,
//           //     color: AppColors.primary.withOpacity(0.08),
//           //     child: Center(
//           //       child: Padding(
//           //         padding: EdgeInsets.only(bottom: 140.h),
//           //         child: Image.asset(
//           //           "assets/images/applogo.png",
//           //           width: 200.w,
//           //           fit: BoxFit.contain,
//           //         ),
//           //       ),
//           //     ),
//           //   ),
//           // ),
//
//           /// Elegant Background Layer
//           Positioned.fill(
//             child: Container(
//               color: AppColors.background,
//               child: Stack(
//                 children: [
//
//                   /// Decorative Soft Circle 1
//                   Positioned(
//                     top: -80,
//                     right: -60,
//                     child: Container(
//                       width: 220,
//                       height: 220,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: AppColors.secondary.withOpacity(0.08),
//                       ),
//                     ),
//                   ),
//
//                   /// Decorative Soft Circle 2
//
//                   // Positioned(
//                   //   bottom: 120,
//                   //   left: -60,
//                   //   child: Container(
//                   //     width: 180,
//                   //     height: 180,
//                   //     decoration: BoxDecoration(
//                   //       shape: BoxShape.circle,
//                   //       color: AppColors.primary.withOpacity(0.05),
//                   //     ),
//                   //   ),
//                   // ),
//
//                   /// Logo with Glow Effect
//                   Center(
//                     child: Padding(
//                       padding: EdgeInsets.only(bottom: 160.h),
//                       child: Container(
//                         padding: const EdgeInsets.all(30),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.6),
//                           boxShadow: [
//                             BoxShadow(
//                               color: AppColors.primary.withOpacity(0.08),
//                               blurRadius: 40,
//                               spreadRadius: 10,
//                             ),
//                           ],
//                         ),
//                         child: Image.asset(
//                           "assets/images/AppIconBigSize.png",
//                           width: 140.w,
//                           fit: BoxFit.contain,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           /// Soft Gradient Overlay (Top → Bottom)
//           Positioned.fill(
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     AppColors.primary .withOpacity(0.35),
//                     AppColors.background.withOpacity(0.15),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           /// Bottom Elegant Panel
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: SafeArea(
//               child: Container(
//                 padding: EdgeInsets.fromLTRB(
//                   28.w,
//                   32.h,
//                   28.w,
//                   30.h,
//                 ),
//                 decoration: BoxDecoration(
//                   color: AppColors.background,
//                   borderRadius: BorderRadius.vertical(
//                     top: Radius.circular(36.r),
//                   ),
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//
//                     /// Accent Line
//                     Container(
//                       width: 50.w,
//                       height: 4,
//                       decoration: BoxDecoration(
//                         color: AppColors.secondary,
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                     ),
//
//                     SizedBox(height: 24.h),
//
//                     /// Title
//                     Text(
//                       "Welcome to Onexhib",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 26.sp,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.dark,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//
//                     SizedBox(height: 12.h),
//
//                     /// Subtitle
//                     Text(
//                       "Experience exhibitions like never before.\nCreate your account to begin.",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         height: 1.6,
//                         color: AppColors.dark.withOpacity(0.65),
//                       ),
//                     ),
//
//                     SizedBox(height: 32.h),
//
//                     /// Create Account Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 54,
//                       child: ElevatedButton(
//                         onPressed: () => context.push('/signup'),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.primary,
//                           elevation: 0,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                         ),
//                         child: Text(
//                           "Create Account",
//                           style: TextStyle(
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: 14.h),
//
//                     /// Log In Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 54,
//                       child: OutlinedButton(
//                         onPressed: () => context.push('/login'),
//                         style: OutlinedButton.styleFrom(
//                           side: BorderSide(
//                             color: AppColors.primary,
//                             width: 1.3,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                         ),
//                         child: Text(
//                           "Log In",
//                           style: TextStyle(
//                             fontSize: 15.sp,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.primary,
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: 20.h),
//
//                     /// Terms Text
//                     Text(
//                       "By continuing you agree to our Terms & Privacy Policy",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 11.sp,
//                         color: AppColors.dark.withOpacity(0.55),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




////////// Light theme code


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/animated_logo_widget.dart';
import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
import 'package:riverpod_sm_practise/core/widgets/secondary_buutton.dart';



class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      body: Stack(
        children: [

          /// Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppThemeColors.background,
                  AppThemeColors.gold.withOpacity(.06),
                  AppThemeColors.background,
                ],
              ),
            ),
          ),

          /// Top Right Blob
          Positioned(
            top: -80,
            right: -80,
            child: TweenAnimationBuilder<double>(
              duration: const Duration(seconds: 4),
              tween: Tween(begin: -15, end: 15),
              curve: Curves.easeInOut,
              builder: (_, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: child,
                );
              },
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppThemeColors.gold.withOpacity(.10),
                ),
              ),
            ),
          ),

          /// Bottom Left Blob
          Positioned(
            bottom: 250,
            left: -90,
            child: TweenAnimationBuilder<double>(
              duration: const Duration(seconds: 5),
              tween: Tween(begin: 20, end: -20),
              curve: Curves.easeInOut,
              builder: (_, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: child,
                );
              },
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppThemeColors.sage.withOpacity(.08),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [

                const Spacer(),

                /// Logo Section
                TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 1200),
                  tween: Tween(begin: 30, end: 0),
                  curve: Curves.easeOut,
                  builder: (_, value, child) {
                    return Transform.translate(
                      offset: Offset(0, value),
                      child: Opacity(
                        opacity: 1 - value / 30,
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    children: [

                      /// Glow Ring
                      Container(
                        width: 190,
                        height: 190,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppThemeColors.gold.withOpacity(.18),
                              Colors.transparent,
                            ],
                          ),
                        ),
                        child: Center(
                          child: Hero(
                            tag: "app_logo",
                            child: AnimatedLogo(),
                          ),
                        ),
                      ),

                      // SizedBox(height: 20.h),
                      //
                      // Text(
                      //   "ONEXHIB",
                      //   style: TextStyle(
                      //     fontSize: 34.sp,
                      //     fontWeight: FontWeight.w800,
                      //     letterSpacing: 2,
                      //     color: AppThemeColors.primary,
                      //   ),
                      // ),

                      SizedBox(height: 5.h),

                      Text(
                        "Explore • Connect • Experience",
                        style: TextStyle(
                          fontSize: 16.sp,
                          letterSpacing: 1.2,
                          color: AppThemeColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                /// Bottom Card
                TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 900),
                  tween: Tween(begin: 120, end: 0),
                  curve: Curves.easeOutCubic,
                  builder: (_, value, child) {
                    return Transform.translate(
                      offset: Offset(0, value),
                      child: child,
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 60.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.96),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(36.r),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppThemeColors.primary.withOpacity(.08),
                          blurRadius: 30,
                          offset: const Offset(0, -10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        Container(
                          width: 60,
                          height: 8,
                          decoration: BoxDecoration(
                            color: AppThemeColors.gold,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),

                        SizedBox(height: 24.h),

                        Text(
                          "Welcome",
                          style: TextStyle(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w700,
                            color: AppThemeColors.primary,
                          ),
                        ),

                        SizedBox(height: 12.h),

                        Text(
                          "Manage exhibitions, connect with clients and grow your business seamlessly.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.sp,
                            height: 1.6,
                            color: AppThemeColors.textSecondary,
                          ),
                        ),

                        SizedBox(height: 28.h),

                        /// Create Account Button
                        SizedBox(
                          height: 56,
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              gradient: const LinearGradient(
                                colors: [
                                  AppThemeColors.primary,
                                  AppThemeColors.primaryLight,
                                ],
                              ),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                context.push('/signup');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                              ),
                              child: const Text(
                                "Create Account",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 14.h),

                        SizedBox(
                          height: 56,
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              context.push('/login');
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: AppThemeColors.primary,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            child: const Text(
                              "Log In",
                              style: TextStyle(
                                color: AppThemeColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 18.h),

                        Text(
                          "By continuing you agree to our Terms & Privacy Policy",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: AppThemeColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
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