import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/news_list_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/news_viewmodel.dart';
import '../../../core/widgets/news_card.dart';

class NewsFeedScreen extends ConsumerWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsState = ref.watch(newsProvider);

    if (newsState.isLoading || newsState.newsList.isEmpty) {
      return const SizedBox();
    }

    final previewNews = newsState.newsList.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── SECTION HEADER ─────────────────────────────────────────
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Title with gold underline accent
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'News Feed',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColorsNew.primary,   // ✅ AppColorsNew
                      letterSpacing: 0.2,
                    )

                  ),
                  SizedBox(height: 4.h),
                  Container(
                    width: 30.w,
                    height: 2.h,
                    decoration: BoxDecoration(
                      gradient: AppColorsNew.goldGradient,  // ✅ AppColorsNew
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // View All pill button
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (_, a, __) => const NewsListScreen(),
                    transitionsBuilder: (_, anim, __, child) => SlideTransition(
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
                  padding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: AppColorsNew.secondary, width: 1),  // ✅ AppColorsNew
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View All',
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColorsNew.secondary,  // ✅ AppColorsNew
                          letterSpacing: 0.8,
                        )

                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 9.sp,
                        color: AppColorsNew.secondary,  // ✅ AppColorsNew
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── NEWS CARDS ─────────────────────────────────────────────
        ...previewNews.asMap().entries.map((entry) {
          final i = entry.key;
          final news = entry.value;
          return NewsCard(
            news,
            showDivider: i < previewNews.length - 1,
          );
        }),
      ],
    );
  }
}






// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/News_List_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/news_viewmodel.dart';
// import '../../../core/widgets/news_card.dart';
//
// class NewsFeedScreen extends ConsumerWidget {
//   const NewsFeedScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     final newsState = ref.watch(newsProvider);
//
//     if (newsState.isLoading || newsState.newsList.isEmpty) {
//       return const SizedBox();
//     }
//
//     final previewNews = newsState.newsList.take(3).toList();
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         // Padding(
//         //   padding: EdgeInsets.fromLTRB(14.w, 0 , 14.w, 10.h),
//         //
//         //   child: Row(
//         //     children: [
//         //
//         //       Text(
//         //         "News Feed",
//         //         style: TextStyle(
//         //           fontSize: 15.sp,
//         //           fontWeight: FontWeight.w800,
//         //           color: AppColors.dark,
//         //         ),
//         //       ),
//         //
//         //       const Spacer(),
//         //
//         //       GestureDetector(
//         //         onTap: (){
//         //           Navigator.push(
//         //             context,
//         //             MaterialPageRoute(
//         //               builder: (_) => const NewsListScreen(),
//         //             ),
//         //           );
//         //         },
//         //
//         //         child: Text(
//         //           "View All",
//         //           style: TextStyle(
//         //             fontSize: 12.sp,
//         //             color: AppColors.primary,
//         //             fontWeight: FontWeight.w600,
//         //           ),
//         //         ),
//         //       )
//         //
//         //     ],
//         //   ),
//         // ),
//
//
//
//         Padding(
//          // padding: EdgeInsets.fromLTRB(14.w,0,14.w,10.h),
//           padding: EdgeInsets.fromLTRB(14.w,0,14.w,5.h),
//
//           child: Row(
//             children: [
//
//               Text(
//                 "News Feed",
//                 style: TextStyle(
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.dark,
//                 ),
//               ),
//
//               const Spacer(),
//
//               GestureDetector(
//                 onTap: (){
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const NewsListScreen(),
//                     ),
//                   );
//                 },
//
//                 child: Text(
//                   "View All",
//                   style: TextStyle(
//                     fontSize: 12.sp,
//                     color: AppColors.secondary,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//
//         ...previewNews.map((news) => NewsCard(news)),
//
//       ],
//     );
//   }
// }