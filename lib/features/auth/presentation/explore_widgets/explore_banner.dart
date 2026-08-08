import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';

import 'explore_constants.dart';

// =============================================================================
// BANNER — Image and text separated, better layout
// =============================================================================
class ExploreBanner extends StatefulWidget {
  final List<Exhibition> events;
  final AppTheme theme;
  const ExploreBanner({super.key, required this.events, required this.theme});

  @override
  State<ExploreBanner> createState() => _ExploreBannerState();
}

class _ExploreBannerState extends State<ExploreBanner> with TickerProviderStateMixin {
  int _current = 0;
  final CarouselSliderController _ctrl = CarouselSliderController();
  late AnimationController _textAnim;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();
    _textAnim = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 420));
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _textAnim, curve: Curves.easeOut));
    _textSlide =
        Tween<Offset>(begin: const Offset(0, .12), end: Offset.zero).animate(
            CurvedAnimation(parent: _textAnim, curve: Curves.easeOutCubic));
    _textAnim.forward();
  }

  @override
  void dispose() {
    _textAnim.dispose();
    super.dispose();
  }

  void _onChange(int i) {
    _textAnim.reset();
    setState(() => _current = i);
    _textAnim.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),

        // ── Carousel Image Only (No text overlay) ──
        Padding(
          padding: EdgeInsets.symmetric(horizontal: kH.w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: CarouselSlider.builder(
              carouselController: _ctrl,
              itemCount: widget.events.length,
              options: CarouselOptions(
                height: 200.h,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                autoPlayAnimationDuration:
                const Duration(milliseconds: 720),
                autoPlayCurve: Curves.easeInOutCubic,
                enlargeCenterPage: false,
                viewportFraction: 1.0,
                onPageChanged: (i, _) => _onChange(i),
              ),
              itemBuilder: (_, index, __) {
                final event = widget.events[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ExhibitionDetailScreen(
                              exhibitionId: event.id.toString(),
                              event: event))),
                  child: RepaintBoundary(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Full bleed image
                        Container(
                          color: Colors.white,
                          child: Image.network(
                            event.exhibitionUrl ?? '',
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high,
                            loadingBuilder: (_, child, p) {
                              if (p == null) return child;
                              return Container(color: widget.theme.divider,
                                  child: Center(child: CircularProgressIndicator(
                                      strokeWidth: 1.8, color: widget.theme.accent)));
                            },
                            errorBuilder: (_, __, ___) => Container(
                              color: widget.theme.divider,
                              child: Icon(Icons.image_not_supported_outlined,
                                  size: 32, color: widget.theme.textMuted),
                            ),
                          ),
                        ),

                        // Category badge - top left
                        Positioned(
                          top: 12.h,
                          left: 12.w,
                          child: BannerPill(
                            label: (event.category ?? 'EXHIBITION').toUpperCase(),
                            theme: widget.theme,
                          ),
                        ),

                        // Bookmark - top right
                        Positioned(
                          top: 10.h,
                          right: 10.w,
                          child: Container(
                            width: 34.w,
                            height: 34.w,
                            decoration: BoxDecoration(
                                color: Colors.black.withOpacity(.32),
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(
                                    color: Colors.white.withOpacity(.12),
                                    width: .5)),
                            child: LargeBookmarkButton(
                                exhibitionId: event.id ?? ''),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        SizedBox(height: 16.h),

        // ── Text Content BELOW the image ──
        Padding(
          padding: EdgeInsets.symmetric(horizontal: kH.w),
          child: FadeTransition(
            opacity: _textFade,
            child: SlideTransition(
              position: _textSlide,
              child: BannerTextSection(
                event: widget.events[_current],
                theme: widget.theme,
              ),
            ),
          ),
        ),

        SizedBox(height: 16.h),

        // ── Pill indicators ──
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.events.length, (i) {
            final active = i == _current;
            return GestureDetector(
              onTap: () => _ctrl.animateToPage(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: active ? 24.w : 6.w,
                height: 6.h,
                decoration: BoxDecoration(
                  color: active ? widget.theme.primary : widget.theme.border,
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ── Separated text content widget
class BannerTextSection extends StatelessWidget {
  final Exhibition event;
  final AppTheme theme;
  const BannerTextSection({super.key, required this.event, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // "FEATURED" label
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
          decoration: BoxDecoration(
            color: AppThemeColors.gold.withOpacity(.12),
            borderRadius: BorderRadius.circular(4.r),
            border: Border.all(
                color: AppThemeColors.gold.withOpacity(.35), width: .6),
          ),
          child: Text('FEATURED',
              style: TextStyle(
                  fontSize: 7.5.sp,
                  fontWeight: FontWeight.w700,
                  color: AppThemeColors.gold,
                  letterSpacing: 1.1)),
        ),
        SizedBox(height: 8.h),
        // Exhibition name
        Text(event.exhibitionName ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w800,
                color: theme.textMain,
                height: 1.2,
                letterSpacing: -.2)),
        SizedBox(height: 10.h),
        // Meta row
        Row(
          children: [
            Icon(Icons.location_on_outlined,
                size: 12, color: theme.accent),
            SizedBox(width: 5.w),
            Expanded(
                child: Text(event.venue ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 11.sp,
                        color: theme.textSecondary,
                        fontWeight: FontWeight.w500))),
            SizedBox(width: 12.w),
            Icon(Icons.calendar_today_rounded,
                size: 11, color: theme.accentGold),
            SizedBox(width: 5.w),
            Text(event.startingDate?.toString().split(' ').first ?? '',
                style: TextStyle(
                    fontSize: 11.sp,
                    color: theme.textSecondary,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }
}

class BannerPill extends StatelessWidget {
  final String label;
  final AppTheme theme;
  const BannerPill({super.key, required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.38),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: Colors.white.withOpacity(.12), width: .5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 4.w,
            height: 4.w,
            decoration: BoxDecoration(
                color: theme.accentGold, shape: BoxShape.circle),
          ),
          SizedBox(width: 5.w),
          Text(label,
              style: TextStyle(
                  fontSize: 8.5.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: .7)),
        ],
      ),
    );
  }
}

// =============================================================================
// COUNTER ROW
// =============================================================================
class CounterRow extends StatelessWidget {
  final AppTheme theme;
  final int ongoingCount, upcomingCount, previousCount;
  const CounterRow({
    super.key,
    required this.theme,
    required this.ongoingCount,
    required this.upcomingCount,
    required this.previousCount,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.bolt_rounded, ongoingCount, 'Ongoing', AppThemeColors.accent, 'Live now'),
      (Icons.upcoming_rounded, upcomingCount, 'Upcoming', AppThemeColors.sage, 'Coming soon'),
      (Icons.history_rounded, previousCount, 'Previous', AppThemeColors.gold, 'Past events'),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(kH.w, 16.h, kH.w, 0),
      child: Container(
        padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 14.h),
        decoration: BoxDecoration(
          color: AppThemeColors.primary,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
                color: AppThemeColors.primary.withOpacity(.18),
                blurRadius: 18,
                offset: const Offset(0, 7))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Container(
                width: 4.w,
                height: 4.w,
                decoration: BoxDecoration(
                    color: AppThemeColors.gold, shape: BoxShape.circle),
              ),
              SizedBox(width: 6.w),
              Text('EXHIBITION INSIGHTS',
                  style: TextStyle(
                      fontSize: 8.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                      color: AppThemeColors.gold)),
            ]),
            SizedBox(height: 12.h),
            Row(
              children: List.generate(3, (i) {
                final item = items[i];
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: i == 2 ? 0 : 6.w),
                    padding:
                    EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.06),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                          color: Colors.white.withOpacity(.07), width: .7),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 28.w,
                          height: 28.w,
                          decoration: BoxDecoration(
                              color: item.$4.withOpacity(.14),
                              shape: BoxShape.circle),
                          child: Icon(item.$1, size: 14, color: item.$4),
                        ),
                        SizedBox(height: 7.h),
                        Text(item.$2.toString(),
                            style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1)),
                        SizedBox(height: 3.h),
                        Text(item.$3,
                            style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withOpacity(.6))),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
