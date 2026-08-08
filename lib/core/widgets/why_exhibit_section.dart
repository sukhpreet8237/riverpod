import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/why_exhibit_detail_screen.dart';

class WhyExhibitSection extends StatelessWidget {
  const WhyExhibitSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Stack(
        children: [
          // ── MAIN CARD ──────────────────────────────────────────────
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColorsNew.surface,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColorsNew.border, width: 1),
              boxShadow: [
                BoxShadow(
                  color: AppColorsNew.primary.withOpacity(0.06),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: AppColorsNew.primary.withOpacity(0.03),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── HEADER ROW ───────────────────────────────────────
                Row(
                  children: [
                    // Icon badge
                    Container(
                      width: 36.w,
                      height: 36.w,
                      decoration: BoxDecoration(
                        color: AppColorsNew.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        Icons.lightbulb_circle_outlined,
                        color: AppColorsNew.primary,
                        size: 20.sp,
                      ),
                    ),

                    SizedBox(width: 10.w),

                    // Title
                    Expanded(
                      child: Text(
                        'Purpose of Onexhib',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColorsNew.primary,
                          letterSpacing: 0.2,
                        )

                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10.h),

                // ── GOLD RULE ────────────────────────────────────────
                Container(
                  width: 30.w,
                  height: 2.h,
                  decoration: BoxDecoration(
                    gradient: AppColorsNew.goldGradient,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),

                SizedBox(height: 12.h),

                // ── PREVIEW TEXT ─────────────────────────────────────
                Text(
                  "The primary purpose of our exhibition app is to create a centralized"
                      " digital platform where users can easily discover, explore, and participate in exhibitions.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 15.sp,
                    height: 1.65,
                    color: AppColorsNew.textDark,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 12.h),

                // ── VIEW MORE BUTTON ─────────────────────────────────
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, a, __) =>
                        const WhyExhibitDetailScreen(),
                        transitionsBuilder: (_, anim, __, child) =>
                            SlideTransition(
                              position: Tween(
                                begin: const Offset(1, 0),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                  parent: anim, curve: Curves.easeOutCubic)),
                              child: child,
                            ),
                        transitionDuration: const Duration(milliseconds: 320),
                      ),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColorsNew.secondary, width: 1),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'View More',
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColorsNew.secondary,
                              letterSpacing: 0.8,
                            )


                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 9.sp,
                            color: AppColorsNew.secondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── GOLD LEFT ACCENT BAR ──────────────────────────────────
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 3,
              decoration: BoxDecoration(
                color: AppColorsNew.gold,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(14.r),
                  bottomLeft: Radius.circular(14.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}