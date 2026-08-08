// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/features/auth/model/news_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/News_deatil_Screen.dart';
//
// class NewsCard extends StatelessWidget {
//   final News news;
//
//   const NewsCard(this.news,{super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return GestureDetector(
//
//       onTap: (){
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => NewsDetailScreen(news),
//           ),
//         );
//       },
//
//       child: Container(
//
//         margin: EdgeInsets.fromLTRB(14.w,0,14.w,12.h),
//         padding: EdgeInsets.all(12.w),
//
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//
//           border: Border.all(
//             color: AppColors.secondary.withOpacity(.08),
//           ),
//
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(.04),
//               blurRadius: 10,
//               offset: const Offset(0,3),
//             )
//           ],
//         ),
//
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//
//           children: [
//
//             /// IMAGE
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//
//               child: Image.network(
//                 news.image,
//                 width: 80.w,
//                 height: 80.w,
//                 fit: BoxFit.cover,
//               ),
//             ),
//
//             SizedBox(width: 12.w),
//
//             /// TEXT
//             Expanded(
//               child: Column(
//
//                 crossAxisAlignment: CrossAxisAlignment.start,
//
//                 children: [
//
//                   /// CATEGORY
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 8.w,
//                       vertical: 3.h,
//                     ),
//
//                     decoration: BoxDecoration(
//                       color: AppColors.primary.withOpacity(.08),
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//
//                     child: Text(
//                       news.category,
//                       style: TextStyle(
//                         fontSize: 9.sp,
//                         color: AppColors.primary,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(height: 6.h),
//
//                   /// TITLE
//                   Text(
//                     news.title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//
//                     style: TextStyle(
//                       fontSize: 13.sp,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.dark,
//                     ),
//                   ),
//
//                   SizedBox(height: 6.h),
//
//                   /// DESCRIPTION PREVIEW
//                   Text(
//                     news.description,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//
//                     style: TextStyle(
//                       fontSize: 11.sp,
//                       color: AppColors.textLight,
//                       height: 1.4,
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




import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/model/news_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/News_deatil_Screen.dart';

class NewsCard extends StatefulWidget {
  final News news;
  final bool showDivider;

  const NewsCard(this.news, {super.key, this.showDivider = true});

  @override
  State<NewsCard> createState() => _NewsCardState();
}

class _NewsCardState extends State<NewsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _lift;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _lift = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── CARD ────────────────────────────────────────────────────
        GestureDetector(
          onTapDown: (_) => _controller.forward(),
          onTapUp: (_) {
            _controller.reverse();
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (_, a, __) => NewsDetailScreen(widget.news),
                transitionsBuilder: (_, anim, __, child) => SlideTransition(
                  position: Tween(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(
                      CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
                  child: child,
                ),
                transitionDuration: const Duration(milliseconds: 320),
              ),
            );
          },
          onTapCancel: () => _controller.reverse(),
          child: AnimatedBuilder(
            animation: _lift,
            builder: (_, child) => Transform.translate(
              offset: Offset(0, -2 * _lift.value),
              child: child,
            ),
            child: Stack(
              children: [
                // ── MAIN CARD CONTAINER (uniform border — no crash) ──
                Container(
                  margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                  padding: EdgeInsets.all(13.w),
                  decoration: BoxDecoration(
                    color: AppColorsNew.surface,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(
                      color: AppColorsNew.border,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColorsNew.primary.withOpacity(.06),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                      BoxShadow(
                        color: AppColorsNew.primary.withOpacity(.03),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── IMAGE ──────────────────────────────────────
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.r),
                        child: Image.network(
                          widget.news.image,
                          width: 82.w,
                          height: 82.w,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 82.w,
                            height: 82.w,
                            color: AppColorsNew.surfaceAlt,
                            child: Icon(
                              Icons.image_outlined,
                              color: AppColorsNew.rule,
                              size: 28.sp,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 13.w),

                      // ── TEXT ───────────────────────────────────────
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // CATEGORY BADGE
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 3.h),
                              decoration: BoxDecoration(
                                color: AppColorsNew.primary.withOpacity(.07),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                widget.news.category.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 8.sp,
                                  fontWeight: FontWeight.w800,
                                  color: AppColorsNew.primary,
                                  letterSpacing: 1.2,
                                )

                              ),
                            ),

                            SizedBox(height: 7.h),

                            // TITLE
                            Text(
                              widget.news.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.5.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColorsNew.dark,
                                height: 1.35,
                              )


                            ),

                            SizedBox(height: 5.h),

                            // DESCRIPTION
                            Text(
                              widget.news.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: AppColorsNew.textLight,
                                height: 1.5,
                                fontWeight: FontWeight.w300,
                              )


                            ),

                            SizedBox(height: 8.h),

                            // META ROW
                            // Row(
                            //   children: [
                            //     Icon(
                            //       Icons.schedule_rounded,
                            //       size: 9.sp,
                            //       color: AppColorsNew.textMuted,
                            //     ),
                            //     SizedBox(width: 3.w),
                            //     Text(
                            //       '3h ago',
                            //       style: GoogleFonts.lato(
                            //         fontSize: 9.sp,
                            //         color: AppColorsNew.textMuted,
                            //         fontWeight: FontWeight.w700,
                            //         letterSpacing: 0.5,
                            //       ),
                            //     ),
                            //     SizedBox(width: 8.w),
                            //     Container(
                            //       width: 3,
                            //       height: 3,
                            //       decoration: BoxDecoration(
                            //         color: AppColorsNew.rule,
                            //         shape: BoxShape.circle,
                            //       ),
                            //     ),
                            //     SizedBox(width: 8.w),
                            //     Text(
                            //       '5 min read',
                            //       style: GoogleFonts.lato(
                            //         fontSize: 9.sp,
                            //         color: AppColorsNew.textMuted,
                            //         letterSpacing: 0.3,
                            //       ),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ── GOLD LEFT ACCENT BAR (layered via Stack) ─────────
                // This avoids the non-uniform border + borderRadius crash
                Positioned(
                  left: 16.w,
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
          ),
        ),

        // ── ORNAMENT DIVIDER ─────────────────────────────────────────
        if (widget.showDivider)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
            child: Row(
              children: [
                Expanded(
                  child: Divider(color: AppColorsNew.rule, height: 1),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Text(
                    '✦',
                    style: TextStyle(
                      color: AppColorsNew.gold,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(color: AppColorsNew.rule, height: 1),
                ),
              ],
            ),
          ),
      ],
    );
  }
}