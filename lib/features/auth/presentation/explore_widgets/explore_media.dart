import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/News_deatil_Screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/news_viewmodel.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'explore_cards.dart';
import 'explore_constants.dart';

// =============================================================================
// VIDEO AD
// =============================================================================
class PremiumAdvertisementVideo extends StatefulWidget {
  final AppTheme theme;
  const PremiumAdvertisementVideo({super.key, required this.theme});

  @override
  State<PremiumAdvertisementVideo> createState() =>
      _PremiumAdvertisementVideoState();
}

class _PremiumAdvertisementVideoState
    extends State<PremiumAdvertisementVideo> {
  late VideoPlayerController controller;
  bool initialized = false;
  bool alreadyPlayed = false;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.networkUrl(
        Uri.parse(
            'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'));
    _initVideo();
  }

  Future<void> _initVideo() async {
    await controller.initialize();
    await controller.setVolume(0);
    if (mounted) setState(() => initialized = true);
  }

  Future<void> _playVideo() async {
    if (alreadyPlayed) return;
    alreadyPlayed = true;
    await controller.play();
    await Future.delayed(const Duration(milliseconds: 2800));
    if (mounted) await controller.pause();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!initialized) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: kSectionGap.h),
        SectionHeader(
            title: 'Featured Partner',
            subtitle: 'Sponsored exhibition',
            theme: widget.theme),
        SizedBox(height: 16.h),
        VisibilityDetector(
          key: const Key('premium-video'),
          onVisibilityChanged: (info) {
            if (info.visibleFraction > .55) _playVideo();
          },
          child: GestureDetector(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const AdvertisementDetailScreen())),
            child: Container(
              height: 194.h,
              margin: EdgeInsets.symmetric(horizontal: kH.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(kCardRadius.r),
                boxShadow: [
                  BoxShadow(
                      color: widget.theme.primary.withOpacity(.15),
                      blurRadius: 18,
                      offset: const Offset(0, 7))
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(kCardRadius.r),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    FittedBox(
                      fit: BoxFit.contain,
                      child: SizedBox(
                        width: controller.value.size.width,
                        height: controller.value.size.height,
                        child: VideoPlayer(controller),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(.7)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter),
                      ),
                    ),
                    Positioned(
                      top: 11.h,
                      right: 11.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 3.5.h),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(.42),
                          borderRadius: BorderRadius.circular(5.r),
                          border: Border.all(
                              color: Colors.white.withOpacity(.1), width: .5),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Container(
                            width: 3.5.w,
                            height: 3.5.w,
                            decoration: BoxDecoration(
                                color: widget.theme.accentGold,
                                shape: BoxShape.circle),
                          ),
                          SizedBox(width: 4.w),
                          Text('SPONSORED',
                              style: TextStyle(
                                  fontSize: 7.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: .8)),
                        ]),
                      ),
                    ),
                    Positioned(
                      left: 14.w,
                      right: 14.w,
                      bottom: 14.h,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('DUBAI EXPO 2026',
                              style: TextStyle(
                                  color: widget.theme.accentGold,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.4,
                                  fontSize: 8.5.sp)),
                          SizedBox(height: 5.h),
                          Text('Experience Global\nBusiness Exhibitions',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19.sp,
                                  fontWeight: FontWeight.w800,
                                  height: 1.25)),
                          SizedBox(height: 10.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 11.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.13),
                              borderRadius: BorderRadius.circular(7.r),
                              border: Border.all(
                                  color: Colors.white.withOpacity(.18),
                                  width: .5),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Learn More',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.5.sp,
                                        fontWeight: FontWeight.w600)),
                                SizedBox(width: 4.w),
                                Icon(Icons.arrow_forward_ios_rounded,
                                    size: 8, color: Colors.white),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 4.h),
      ],
    );
  }
}

class AdvertisementDetailScreen extends StatelessWidget {
  const AdvertisementDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
          backgroundColor: const Color(0xFF0F0F0F),
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white)),
      body: Padding(
        padding: EdgeInsets.all(kH.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dubai Expo 2026',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800)),
            SizedBox(height: 14.h),
            Text(
                "Experience one of the world's largest global business exhibitions with technology, innovation, AI, robotics, startups, and international networking opportunities.",
                style: TextStyle(
                    color: Colors.white60,
                    fontSize: 14.sp,
                    height: 1.7)),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// NEWS SECTION
// =============================================================================
class NewsSection extends ConsumerWidget {
  final AppTheme theme;
  const NewsSection({super.key, required this.theme});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsState = ref.watch(newsProvider);

    if (newsState.isLoading) {
      return SizedBox(
          height: 210.h,
          child: Center(
              child: CircularProgressIndicator(color: theme.accent)));
    }
    if (newsState.newsList.isEmpty) {
      return SizedBox(
          height: 70.h,
          child: Center(
              child: Text('No news available',
                  style: TextStyle(color: theme.textSecondary))));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: kSectionGap.h),
        SectionHeader(
            title: 'Latest News',
            subtitle: 'Industry updates & stories',
            theme: theme,
            onTap: () {}),
        SizedBox(height: 16.h),
        SizedBox(
          height: 228.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: kH.w),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: newsState.newsList.take(5).length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (_, i) {
              final news = newsState.newsList[i];
              return GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(
                        builder: (_) => NewsDetailScreen(news))),
                child: Container(
                  width: 248.w,
                  decoration: BoxDecoration(
                    color: theme.cardBg,
                    borderRadius: BorderRadius.circular(kCardRadius.r),
                    border: Border.all(color: theme.border, width: .8),
                    boxShadow: [
                      BoxShadow(
                          color: theme.shadow,
                          blurRadius: 12,
                          offset: const Offset(0, 5))
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(kCardRadius.r)),
                        child: ExploreNetworkImage(
                          imageUrl: news.image ?? '',
                          width: 248.w,
                          height: 130.h,
                          boxFit: BoxFit.cover,
                          fallbackColor: theme.divider,
                          loadingWidget: Container(
                              height: 130.h,
                              color: theme.divider,
                              child: Center(
                                  child: CircularProgressIndicator(
                                      strokeWidth: 1.8,
                                      color: theme.accent))),
                          errorWidget: Container(
                              height: 130.h,
                              color: theme.divider,
                              child: Center(
                                  child: Icon(
                                      Icons.image_not_supported_outlined,
                                      size: 26,
                                      color: theme.textMuted))),
                        ),
                      ),
                      Padding(
                        padding:
                        EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 12.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(news.title ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: theme.textMain,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.sp,
                                    height: 1.35)),
                            SizedBox(height: 5.h),
                            Text(news.description ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: theme.textSecondary,
                                    fontSize: 11.sp,
                                    height: 1.45)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 4.h),
      ],
    );
  }
}
