import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import '../viewmodel/news_viewmodel.dart';
import '../../../core/widgets/news_card.dart';

class NewsListScreen extends ConsumerWidget {
  const NewsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsState = ref.watch(newsProvider);

    return Scaffold(
      backgroundColor: AppColorsNew.background,  // ✅ AppColorsNew

      // ── ELEGANT APP BAR ──────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: AppColorsNew.primary,   // ✅ AppColorsNew
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 18.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'News Feed',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.3,

              )

            ),
            Text(
              '${newsState.newsList.length} articles',
              style: TextStyle(
                fontSize: 10.sp,
                color: Colors.white.withOpacity(0.55),
                letterSpacing: 0.4,

              )

            ),
          ],
        ),
        // Gold gradient rule under the AppBar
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

      body: newsState.isLoading
          ? Center(
        child: CircularProgressIndicator(
          color: AppColorsNew.gold,   // ✅ AppColorsNew
          strokeWidth: 2,
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        itemCount: newsState.newsList.length,
        itemBuilder: (_, i) => NewsCard(
          newsState.newsList[i],
          showDivider: i < newsState.newsList.length - 1,
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../viewmodel/news_viewmodel.dart';
// import '../../../core/widgets/news_card.dart';
//
// class NewsListScreen extends ConsumerWidget {
//
//   const NewsListScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     final newsState = ref.watch(newsProvider);
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text("News Feed"),
//       ),
//
//       body: ListView.builder(
//
//         padding: EdgeInsets.symmetric(vertical: 10.h),
//
//         itemCount: newsState.newsList.length,
//
//         itemBuilder: (_,i){
//
//           return NewsCard(newsState.newsList[i]);
//
//         },
//       ),
//     );
//   }
// }