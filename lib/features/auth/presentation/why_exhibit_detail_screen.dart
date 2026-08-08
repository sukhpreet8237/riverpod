import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';

class WhyExhibitDetailScreen extends StatelessWidget {
  const WhyExhibitDetailScreen({super.key});

  static const String _fullText =
      "The primary purpose of our exhibition app is to create a centralized digital platform where users can easily discover, explore, and participate in exhibitions.\n\n"
      "In today's fast-paced digital world, information about exhibitions is often scattered across multiple websites, social media pages, and offline advertisements. "
      "This makes it difficult for interested visitors, businesses, and exhibitors to stay informed. Our app solves this problem by bringing all exhibition-related "
      "information into one organized and user-friendly system.\n\n"
      "The app allows users to view detailed information about upcoming, ongoing, and previous exhibitions. Each exhibition listing includes important details such as "
      "location, type of exhibition (business, trade, education, art, technology, etc.), date, time, and organizer information. Instead of searching different platforms "
      "for reliable details, users can access everything in one place.\n\n"
      "Another major purpose of the app is to simplify the registration process. Users can register for exhibitions directly through the app without needing to visit "
      "external websites or fill out complicated forms manually. This improves convenience, saves time, and increases participation rates.\n\n"
      "Additionally, the app provides news and trends related to the exhibition industry. This feature ensures that users stay updated about industry developments, "
      "upcoming opportunities, market changes, and innovations.\n\n"
      "Overall, the purpose of the app is not just to list events, but to create a complete ecosystem that connects visitors, exhibitors, and organizers in a smooth "
      "and efficient digital environment.";

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        slivers: [
          // ── HERO APP BAR ─────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 180.h,
            pinned: true,
            backgroundColor: theme.primary,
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
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Navy gradient background
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: theme.navyGradient,
                    ),
                  ),
                  // Subtle pattern overlay
                  Opacity(
                    opacity: 0.04,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 8),
                      itemBuilder: (_, __) => Container(
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  // Content
                  Positioned(
                    bottom: 24.h,
                    left: 20.w,
                    right: 20.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gold badge
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 5.h),
                          decoration: BoxDecoration(
                            color: theme.accentGold,
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Text(
                            'ABOUT US',
                            style: TextStyle(
                              fontSize: 8.5.sp,
                              fontWeight: FontWeight.w800,
                              color: theme.primary,
                              letterSpacing: 1.4,
                            )

                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Purpose of Onexhib',
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            height: 1.25,
                          )

                        ),
                      ],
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
                      theme.accentGold.withOpacity(0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── BODY ────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              color: theme.bg,
              padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 48.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── ICON + TITLE ──────────────────────────────────
                  Row(
                    children: [
                      Container(
                        width: 38.w,
                        height: 38.w,
                        decoration: BoxDecoration(
                          gradient: theme.navyGradient,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.lightbulb_circle_outlined,
                          color: theme.accentGold,
                          size: 18.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Our Mission',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                              color: theme.textMain,
                              letterSpacing: 0.3,
                            )

                          ),
                          Text(
                            '5 min read',
                            style: TextStyle(
                              fontSize: 9.5.sp,
                              color: theme.textSecondary,

                            )

                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 16.h),

                  // GOLD RULE
                  Container(
                    width: 40.w,
                    height: 2.5.h,
                    decoration: BoxDecoration(
                      gradient: theme.goldGradient,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  SizedBox(height: 18.h),

                  Divider(color: theme.border, height: 1),

                  SizedBox(height: 20.h),

                  // ── ARTICLE BODY (paragraphs split) ───────────────
                  ..._buildParagraphs(_fullText, theme),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildParagraphs(String fullText, AppTheme theme) {
    final paragraphs = fullText.split('\n\n');
    final List<Widget> widgets = [];

    for (int i = 0; i < paragraphs.length; i++) {
      final text = paragraphs[i].trim();
      if (text.isEmpty) continue;

      if (i == 0) {
        // First paragraph gets drop cap
        widgets.add(_buildDropCap(text, theme));
      } else {
        widgets.add(
          Text(
            text,
            textAlign: TextAlign.justify,
            style: TextStyle(
              fontSize: 16.sp,
              height: 1.8,
              color: theme.textMain,
              fontWeight: FontWeight.w400,

            )

          ),
        );
      }

      // Pull quote after 2nd paragraph
      if (i == 1) {
        widgets.add(SizedBox(height: 20.h));
        widgets.add(_buildPullQuote(
          '"Our mission is to connect visitors, exhibitors, and organizers in one seamless digital environment."',
          theme,
        ));
      }

      widgets.add(SizedBox(height: 16.h));
    }

    return widgets;
  }

  Widget _buildDropCap(String text, AppTheme theme) {
    if (text.isEmpty) return const SizedBox();
    final firstLetter = text[0];
    final rest = text.substring(1);

    return RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        children: [
          TextSpan(
            text: firstLetter,
            style: TextStyle(
              fontSize: 25.sp,
              fontWeight: FontWeight.w700,
              color: theme.primaryAccent,
              height: 0.82,

            )

          ),
          TextSpan(
            text: rest,
            style: TextStyle(
              fontSize: 16.sp,
              height: 1.8,
              color: theme.textMain,
              fontWeight: FontWeight.w400,

            )
          ),
        ],
      ),
    );
  }

  Widget _buildPullQuote(String quote, AppTheme theme) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 14.h),
      decoration: BoxDecoration(
        color: theme.accentGold.withOpacity(0.06),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(8.r),
          bottomRight: Radius.circular(8.r),
        ),
        border: Border(
          left: BorderSide(color: theme.accentGold, width: 3),
        ),
      ),
      child: Text(
        quote,
        style: TextStyle(
          fontSize: 14.5.sp,
          fontStyle: FontStyle.italic,
          color: theme.primaryAccent,
          height: 1.6,
          fontWeight: FontWeight.w500,
        )
      ),
    );
  }
}