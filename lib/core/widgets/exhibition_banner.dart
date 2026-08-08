// import 'dart:ui';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import '../../../../core/theme/app_colors.dart';
//
// class PremiumBanner extends StatefulWidget {
//   final List<Exhibition> events;
//   const PremiumBanner({super.key, required this.events});
//
//   @override
//   State<PremiumBanner> createState() => _PremiumBannerState();
// }
//
// class _PremiumBannerState extends State<PremiumBanner> {
//   int _currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         CarouselSlider.builder(
//           itemCount: widget.events.length,
//           options: CarouselOptions(
//             height: 155.h,           // smaller banner
//             autoPlay: true,
//             autoPlayInterval: const Duration(seconds: 4),
//             autoPlayAnimationDuration: const Duration(milliseconds: 700),
//             autoPlayCurve: Curves.easeInOutCubic,
//             enlargeCenterPage: false, // no peeking side cards
//             viewportFraction: 1.0,    // single card fills width
//             onPageChanged: (i, _) => setState(() => _currentIndex = i),
//           ),
//           itemBuilder: (_, index, __) => Padding(
//             padding: EdgeInsets.symmetric(horizontal: 14.w),
//             child: _BannerCard(event: widget.events[index]),
//           ),
//         ),
//
//         SizedBox(height: 8.h),
//
//         // Dot indicators
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(widget.events.length, (i) {
//             final active = i == _currentIndex;
//             return AnimatedContainer(
//               duration: const Duration(milliseconds: 280),
//               curve: Curves.easeOut,
//               margin: EdgeInsets.symmetric(horizontal: 3.w),
//               width: active ? 16.w : 4.w,
//               height: 3.5.h,
//               decoration: BoxDecoration(
//                 color: active
//                     ? AppColors.primary
//                     : AppColors.primary.withOpacity(0.22),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             );
//           }),
//         ),
//       ],
//     );
//   }
// }
//
// class _BannerCard extends StatelessWidget {
//   final Exhibition event;
//   const _BannerCard({required this.event});
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(18),
//       child: Stack(
//         fit: StackFit.expand,
//         children: [
//           // Image
//           Image.network(
//             event.exhibitionUrl ?? '',
//             fit: BoxFit.cover,
//             errorBuilder: (_, __, ___) => Container(
//               color: AppColors.primary.withOpacity(0.10),
//               child: Center(
//                 child: Icon(Icons.image_not_supported_outlined,
//                     color: AppColors.textLight, size: 26),
//               ),
//             ),
//           ),
//
//           // Bottom gradient
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [Colors.transparent, Colors.black.withOpacity(0.62)],
//                 stops: const [0.38, 1.0],
//               ),
//             ),
//           ),
//
//           // Frosted bottom info panel
//           Positioned(
//             bottom: 0, left: 0, right: 0,
//             child: ClipRect(
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
//                 child: Container(
//                   padding: EdgeInsets.fromLTRB(12.w, 9.h, 12.w, 10.h),
//                   color: Colors.black.withOpacity(0.24),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Text(
//                               event.exhibitionName ?? '',
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 13.sp,
//                                 fontWeight: FontWeight.w700,
//                                 letterSpacing: -0.2,
//                               ),
//                             ),
//                             SizedBox(height: 3.h),
//                             Row(children: [
//                               Icon(Icons.calendar_today_rounded,
//                                   size: 9, color: Colors.white60),
//                               SizedBox(width: 4.w),
//                               Text(
//                                 event.startingDate?.toString().split(' ').first ?? '',
//                                 style: TextStyle(color: Colors.white60, fontSize: 10.sp),
//                               ),
//                             ]),
//                           ],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {},
//                         child: Container(
//                           padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Text(
//                             'Explore',
//                             style: TextStyle(
//                               color: AppColors.primary,
//                               fontSize: 10.5.sp,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           // UPCOMING badge
//           Positioned(
//             top: 9, left: 9,
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//               decoration: BoxDecoration(
//                 color: AppColors.primary,
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: Text(
//                 'UPCOMING',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 8.5.sp,
//                   fontWeight: FontWeight.w700,
//                   letterSpacing: 0.6,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import '../../../../core/theme/app_colors.dart';

class PremiumBanner extends StatefulWidget {
  final List<Exhibition> events;
  const PremiumBanner({super.key, required this.events});

  @override
  State<PremiumBanner> createState() => _PremiumBannerState();
}

class _PremiumBannerState extends State<PremiumBanner> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: widget.events.length,
          options: CarouselOptions(
            // Height = image area + info strip below
            height: 210.h,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            autoPlayAnimationDuration: const Duration(milliseconds: 700),
            autoPlayCurve: Curves.easeInOutCubic,
            enlargeCenterPage: false,
            viewportFraction: 1.0,
            onPageChanged: (i, _) => setState(() => _currentIndex = i),
          ),
          itemBuilder: (_, index, __) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: _BannerCard(event: widget.events[index]),
          ),
        ),

        SizedBox(height: 10.h),

        // Dot indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.events.length, (i) {
            final active = i == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              margin: EdgeInsets.symmetric(horizontal: 3.w),
              width: active ? 20.w : 5.w,
              height: 3.5.h,
              decoration: BoxDecoration(
                color: active ? theme.accentGold : theme.border,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  final Exhibition event;
  const _BannerCard({required this.event});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ── IMAGE — fills width, uses BoxFit.cover ──────────
          // The image is wide (like AAHAR ~6:1).
          // We give it a fixed height so it fills the card width
          // and BoxFit.cover fills every pixel — the image is not
          // hidden behind any overlay or widget.
          SizedBox(
            height: 150.h,
            width: double.infinity,
            child: Image.network(
              event.exhibitionUrl ?? '',
              fit: BoxFit.fill,          // fills full width × height
              alignment: Alignment.center,
              errorBuilder: (_, __, ___) => Container(
                color: theme.surfaceAlt,
                child: Center(
                  child: Icon(Icons.image_outlined,
                      color: theme.border, size: 32),
                ),
              ),
            ),
          ),

          // ── INFO STRIP — fully below the image, never covers it ──
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
            decoration: BoxDecoration(
              color: theme.surface,
              border: Border(
                top: BorderSide(color: theme.border, width: 1),
              ),
            ),
            child: Row(
              children: [

                // UPCOMING badge
                Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: theme.accentGold,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    'UPCOMING',
                    style: TextStyle(
                      fontSize: 7.sp,
                      fontWeight: FontWeight.w800,
                      color: theme.primary,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),

                SizedBox(width: 10.w),

                // Name + date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        event.exhibitionName ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: theme.primaryAccent,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Row(children: [
                        Icon(Icons.calendar_today_rounded,
                            size: 9, color: theme.accentGold),
                        SizedBox(width: 4.w),
                        Text(
                          event.startingDate
                              ?.toString()
                              .split(' ')
                              .first ??
                              '',
                          style: TextStyle(
                            color: theme.textSecondary,
                            fontSize: 9.5.sp,
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),

                // Explore button
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: theme.primary,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      'Explore',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9.5.sp,
                        fontWeight: FontWeight.w700,
                      ),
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