import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import '../model/news_model.dart';

class NewsDetailScreen extends StatelessWidget {
  final News news;

  const NewsDetailScreen(this.news, {super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: AppColorsNew.background,  // ✅ AppColorsNew
      body: CustomScrollView(
        slivers: [
          // ── HERO APP BAR ─────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 260.h,
            pinned: true,
            stretch: true,
            backgroundColor: AppColorsNew.primary,  // ✅ AppColorsNew
            leading: Padding(
              padding: EdgeInsets.all(8.w),
              child: GestureDetector(
                onTap: () {
                  SystemChrome.setSystemUIOverlayStyle(
                    const SystemUiOverlayStyle(
                      statusBarIconBrightness: Brightness.dark,
                    ),
                  );
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.3), width: 1),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 15.sp,
                  ),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsets.all(8.w),
                child: Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.3), width: 1),
                  ),
                  child: Icon(
                    Icons.bookmark_border_rounded,
                    color: Colors.white,
                    size: 17.sp,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Hero image
                  Image.network(
                    news.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColorsNew.primary,  // ✅ AppColorsNew
                    ),
                  ),
                  // Gradient overlay
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColorsNew.heroOverlay,  // ✅ AppColorsNew
                    ),
                  ),
                  // Gold category badge bottom-left
                  Positioned(
                    bottom: 16.h,
                    left: 20.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 5.h),
                      decoration: BoxDecoration(
                        color: AppColorsNew.gold,  // ✅ AppColorsNew
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        news.category.toUpperCase(),
                        style: TextStyle(
                          fontSize: 8.5.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColorsNew.primary,  // ✅ AppColorsNew
                          letterSpacing: 1.4,
                        )

                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Gold rule under pinned bar
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      AppColorsNew.gold.withOpacity(0.7),  // ✅ AppColorsNew
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── ARTICLE BODY ─────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              color: AppColorsNew.background,  // ✅ AppColorsNew
              padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 48.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TITLE
                  Text(
                    news.title,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColorsNew.primary,  // ✅ AppColorsNew
                      height: 1.32,
                      letterSpacing: 0.2,
                    )

                  ),

                  SizedBox(height: 14.h),

                  // GOLD RULE
                  Container(
                    width: 40.w,
                    height: 2.5.h,
                    decoration: BoxDecoration(
                      gradient: AppColorsNew.goldGradient,  // ✅ AppColorsNew
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // BYLINE ROW
                  Row(
                    children: [
                      Container(
                        width: 34.w,
                        height: 34.w,
                        decoration: BoxDecoration(
                          gradient: AppColorsNew.navyGradient,  // ✅ AppColorsNew
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          news.category.isNotEmpty
                              ? news.category[0].toUpperCase()
                              : 'N',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColorsNew.gold,  // ✅ AppColorsNew
                          )

                        ),
                      ),
                      SizedBox(width: 10.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Staff Reporter',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColorsNew.textDark,  // ✅ AppColorsNew
                              letterSpacing: 0.3,

                            )

                          ),
                          Text(
                            'Today · 5 min read',
                            style: TextStyle(
                              fontSize: 9.5.sp,
                              color: AppColorsNew.textLight,  // ✅ AppColorsNew
                              letterSpacing: 0.2,

                            )

                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 22.h),

                  Divider(color: AppColorsNew.rule, height: 1),  // ✅ AppColorsNew

                  SizedBox(height: 20.h),

                  // BODY with drop cap
                  _buildArticleBody(news.description),

                  SizedBox(height: 20.h),

                  // PULL QUOTE
                  _buildPullQuote(
                    '"Journalism is the first draft of history. Every word carries the weight of truth."',
                  ),

                  SizedBox(height: 20.h),

                  // SECOND PARAGRAPH
                  // Text(
                  //   news.description,
                  //   style: GoogleFonts.cormorantGaramond(
                  //     fontSize: 16.sp,
                  //     height: 1.8,
                  //     color: AppColorsNew.textDark,  // ✅ AppColorsNew
                  //     fontWeight: FontWeight.w400,
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArticleBody(String text) {
    if (text.isEmpty) return const SizedBox();
    final firstLetter = text[0];
    final rest = text.substring(1);

    return RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        children: [
          // Drop cap first letter
          TextSpan(
            text: firstLetter,
            style: TextStyle(
              fontSize: 52.sp,
              fontWeight: FontWeight.w700,
              color: AppColorsNew.primary,  // ✅ AppColorsNew
              height: 0.82,
            )



          ),
          // Rest of text
          TextSpan(
            text: rest,

            style: TextStyle(
              fontSize: 16.sp,
              height: 1.8,
              color: AppColorsNew.textDark,  // ✅ AppColorsNew
              fontWeight: FontWeight.w400,
            )



          ),
        ],
      ),
    );
  }

  Widget _buildPullQuote(String quote) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 14.h),
      decoration: BoxDecoration(
        color: AppColorsNew.gold.withOpacity(0.06),  // ✅ AppColorsNew
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(8.r),
          bottomRight: Radius.circular(8.r),
        ),
        border: Border(
          left: BorderSide(
            color: AppColorsNew.gold,  // ✅ AppColorsNew — only left border, no borderRadius conflict
            width: 3,
          ),
        ),
      ),
      child: Text(
        quote,
        style: TextStyle(
          fontSize: 14.5.sp,
          fontStyle: FontStyle.italic,
          color: AppColorsNew.primary,  // ✅ AppColorsNew
          height: 1.6,
          fontWeight: FontWeight.w500,
        )


      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import '../model/news_model.dart';
//
// class NewsDetailScreen extends StatelessWidget {
//
//   final News news;
//
//   const NewsDetailScreen(this.news,{super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       backgroundColor: AppColors.background,
//
//       appBar: AppBar(
//         title: const Text("News Detail"),
//       ),
//
//       body: SingleChildScrollView(
//
//         child: Column(
//
//           crossAxisAlignment: CrossAxisAlignment.start,
//
//           children: [
//
//             /// IMAGE
//             Image.network(
//               news.image,
//               width: double.infinity,
//               height: 220.h,
//               fit: BoxFit.cover,
//             ),
//
//             SizedBox(height: 18.h),
//
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//
//               child: Column(
//
//                 crossAxisAlignment: CrossAxisAlignment.start,
//
//                 children: [
//
//                   /// CATEGORY
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 10.w,
//                       vertical: 4.h,
//                     ),
//
//                     decoration: BoxDecoration(
//                       color: AppColors.secondary.withOpacity(.1),
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//
//                     child: Text(
//                       news.category,
//                       style: TextStyle(
//                         color: AppColors.secondary,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(height: 12.h),
//
//                   /// TITLE
//                   Text(
//                     news.title,
//                     style: TextStyle(
//                       fontSize: 20.sp,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.dark,
//                     ),
//                   ),
//
//                   SizedBox(height: 16.h),
//
//                   /// DESCRIPTION
//                   Text(
//                     news.description,
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       height: 1.7,
//                       color: AppColors.textDark,
//                     ),
//                   ),
//
//                   SizedBox(height: 30.h),
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }