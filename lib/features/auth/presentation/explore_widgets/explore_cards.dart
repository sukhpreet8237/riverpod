import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/utils/dominant_color_extractor.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/wishlist/wishlist_bookmark_buttoon.dart';

import 'explore_constants.dart';

// =============================================================================
// UNIVERSAL SECTION HEADER — HIGHLIGHTED
// =============================================================================
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final AppTheme theme;
  final VoidCallback? onTap;
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    required this.theme,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kH.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Gold left accent bar
          Container(
            width: 4.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: theme.accentGold,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main title with enhanced styling
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w900,
                          color: theme.textMain,
                          letterSpacing: -.4,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ],
                ),
                if (subtitle != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: theme.textMuted,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 8.w),
          if (onTap != null) ViewAllButton(theme: theme, onTap: onTap!),
        ],
      ),
    );
  }
}

class ViewAllButton extends StatefulWidget {
  final AppTheme theme;
  final VoidCallback onTap;
  const ViewAllButton({super.key, required this.theme, required this.onTap});

  @override
  State<ViewAllButton> createState() => _ViewAllButtonState();
}

class _ViewAllButtonState extends State<ViewAllButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 130),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: .94,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Transform.scale(
          scale: _scale.value,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
            decoration: BoxDecoration(
              color: widget.theme.primary,
              borderRadius: BorderRadius.circular(9.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 10.5.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: .2,
                  ),
                ),
                SizedBox(width: 3.w),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 8,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ENHANCED NETWORK IMAGE — OPTIMIZED
// =============================================================================
class ExploreNetworkImage extends StatefulWidget {
  final String imageUrl;
  final double width, height;
  final BoxFit boxFit;
  final Color fallbackColor;
  final Widget? loadingWidget, errorWidget;

  const ExploreNetworkImage({
    super.key,
    required this.imageUrl,
    required this.width,
    required this.height,
    this.boxFit = BoxFit.contain,
    this.fallbackColor = const Color(0xFFEBE8E3),
    this.loadingWidget,
    this.errorWidget,
  });

  @override
  State<ExploreNetworkImage> createState() => _ExploreNetworkImageState();
}

class _ExploreNetworkImageState extends State<ExploreNetworkImage> {
  Color dominantColor = const Color(0xFFEBE8E3);

  @override
  void initState() {
    super.initState();
    _extractColor();
  }

  Future<void> _extractColor() async {
    final color = await DominantColorExtractor.getColor(
      widget.imageUrl,
      fallback: widget.fallbackColor,
    );
    if (mounted) setState(() => dominantColor = color);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      // color: dominantColor,
      color: widget.fallbackColor,
      child: RepaintBoundary(
        child: Container(
          color: Colors.white,
          child: Image.network(
            widget.imageUrl,
            fit: widget.boxFit,
            width: widget.width,
            height: widget.height,
            filterQuality: FilterQuality.medium,
            cacheWidth: (widget.width * 1.5).toInt(),
            cacheHeight: (widget.height * 1.5).toInt(),
            loadingBuilder: (_, child, p) {
              if (p == null) return child;
              return widget.loadingWidget ??
                  Center(
                    child: CircularProgressIndicator(
                      value: p.expectedTotalBytes != null
                          ? p.cumulativeBytesLoaded / p.expectedTotalBytes!
                          : null,
                      strokeWidth: 2,
                    ),
                  );
            },
            errorBuilder: (_, __, ___) =>
                widget.errorWidget ??
                Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 32,
                    color: Colors.white24,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// HORIZONTAL SECTION — OPTIMIZED FOR PERFORMANCE
// =============================================================================
class HorizontalEventSection extends StatelessWidget {
  final String title, subtitle, badge;
  final Color badgeColor;
  final List<Exhibition> events;
  final AppTheme theme;
  final void Function(Exhibition) onTap;
  final VoidCallback onViewAll;

  const HorizontalEventSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.badgeColor,
    required this.events,
    required this.theme,
    required this.onTap,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: kSectionGap.h),
        SectionHeader(
          title: title,
          subtitle: subtitle,
          theme: theme,
          onTap: onViewAll,
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 306.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: kH.w),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: events.length,
            separatorBuilder: (_, __) => SizedBox(width: 14.w),
            itemBuilder: (ctx, i) => RepaintBoundary(
              child: EventCard(
                event: events[i],
                theme: theme,
                badge: badge,
                badgeColor: badgeColor,
                onTap: () => onTap(events[i]),
              ),
            ),
          ),
        ),
        SizedBox(height: 4.h),
      ],
    );
  }
}

// =============================================================================
// EVENT CARD — OPTIMIZED
// =============================================================================
class EventCard extends StatefulWidget {
  final Exhibition event;
  final AppTheme theme;
  final String badge;
  final Color badgeColor;
  final VoidCallback onTap;

  const EventCard({
    super.key,
    required this.event,
    required this.theme,
    required this.badge,
    required this.badgeColor,
    required this.onTap,
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: .97,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Card is 72% of screen width
    final cardW = MediaQuery.of(context).size.width * .72;
    final imageH = 182.h;

    // Fixed-height card: cap the system font-size scale so accessibility
    // "large text" settings can't blow past the card's height and overflow.
    final cappedTextScaler = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: 1.15);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: cappedTextScaler),
      child: GestureDetector(
        onTapDown: (_) => _ctrl.forward(),
        onTapUp: (_) {
          _ctrl.reverse();
          widget.onTap();
        },
        onTapCancel: () => _ctrl.reverse(),
        child: AnimatedBuilder(
          animation: _scale,
          builder: (_, child) =>
              Transform.scale(scale: _scale.value, child: child),
          child: Container(
            width: cardW,
            decoration: BoxDecoration(
              color: widget.theme.cardBg,
              borderRadius: BorderRadius.circular(kCardRadius.r),
              border: Border.all(color: widget.theme.border, width: .8),
              boxShadow: [
                BoxShadow(
                  color: widget.theme.shadow,
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Image ──
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(kCardRadius.r),
                  ),
                  child: Stack(
                    children: [
                      ExploreNetworkImage(
                        imageUrl: widget.event.exhibitionUrl ?? '',
                        width: cardW,
                        height: imageH,
                        boxFit: BoxFit.contain,
                        fallbackColor: widget.theme.divider,
                        loadingWidget: Container(
                          height: imageH,
                          color: widget.theme.divider,
                          child: Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 1.8,
                              color: widget.theme.accent,
                            ),
                          ),
                        ),
                        errorWidget: Container(
                          height: imageH,
                          color: widget.theme.divider,
                          child: Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              size: 26,
                              color: widget.theme.textMuted,
                            ),
                          ),
                        ),
                      ),
                      // Subtle bottom gradient on image
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(.18),
                              ],
                              stops: const [.55, 1.0],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),
                      // Bookmark
                      Positioned(
                        top: 9.h,
                        right: 9.w,
                        child: Container(
                          width: 32.w,
                          height: 32.w,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(.28),
                            shape: BoxShape.circle,
                          ),
                          child: LargeBookmarkButton(
                            exhibitionId: widget.event.id ?? '',
                          ),
                        ),
                      ),
                      // Badge
                      Positioned(
                        bottom: 10.h,
                        left: 10.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 3.5.h,
                          ),
                          decoration: BoxDecoration(
                            color: widget.badgeColor,
                            borderRadius: BorderRadius.circular(5.r),
                            boxShadow: [
                              BoxShadow(
                                color: widget.badgeColor.withOpacity(.3),
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            widget.badge,
                            style: TextStyle(
                              fontSize: 7.5.sp,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: .5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Info ──
                Padding(
                  padding: EdgeInsets.fromLTRB(13.w, 12.h, 13.w, 13.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.event.exhibitionName ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w800,
                          color: widget.theme.textMain,
                          height: 1.25,
                          letterSpacing: -.2,
                        ),
                      ),
                      SizedBox(height: 9.h),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 12,
                            color: widget.theme.accent,
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              widget.event.venue ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: widget.theme.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 11,
                            color: widget.theme.accentGold,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            widget.event.startingDate
                                    ?.toString()
                                    .split(' ')
                                    .first ??
                                '',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: widget.theme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// PROMO BANNER
// =============================================================================
class PromoBanner extends StatelessWidget {
  final AppTheme theme;
  const PromoBanner({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(kH.w, kSectionGap.h, kH.w, 0),
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: theme.primary,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: theme.primary.withOpacity(.2),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 7.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: theme.accentGold.withOpacity(.14),
                      borderRadius: BorderRadius.circular(4.r),
                      border: Border.all(
                        color: theme.accentGold.withOpacity(.3),
                        width: .7,
                      ),
                    ),
                    child: Text(
                      'EARLY BIRD',
                      style: TextStyle(
                        fontSize: 7.5.sp,
                        fontWeight: FontWeight.w800,
                        color: theme.accentGold,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Get 30% Off\nPremium Passes',
                    style: TextStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.28,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 13.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Book Now',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w800,
                              color: theme.primary,
                              letterSpacing: .2,
                            ),
                          ),
                          SizedBox(width: 3.w),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 8,
                            color: theme.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 14.w),
            // Circular percentage badge
            Container(
              width: 74.w,
              height: 74.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.07),
                border: Border.all(
                  color: Colors.white.withOpacity(.12),
                  width: .7,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '30%',
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                  Text(
                    'OFF',
                    style: TextStyle(
                      fontSize: 8.sp,
                      fontWeight: FontWeight.w700,
                      color: theme.accentGold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// ADD EXHIBITION CTA — dashboard entry point for organisers/prospective
// organisers to list their own exhibition.
// =============================================================================
class AddExhibitionBanner extends StatelessWidget {
  final AppTheme theme;
  final VoidCallback onTap;
  const AddExhibitionBanner({
    super.key,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(kH.w, kSectionGap.h, kH.w, 0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            gradient: theme.navyGradient,
            borderRadius: BorderRadius.circular(18.r),
            boxShadow: [
              BoxShadow(
                color: theme.primary.withOpacity(.2),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 52.w,
                height: 52.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.accentGold.withOpacity(.14),
                  border: Border.all(
                    color: theme.accentGold.withOpacity(.3),
                    width: .7,
                  ),
                ),
                child: Icon(
                  Icons.add_business_rounded,
                  color: theme.accentGold,
                  size: 24,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Host Your Own Exhibition',
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.25,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'List your event and reach exhibitors near you',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.white.withOpacity(.65),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Add',
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w800,
                        color: theme.primary,
                        letterSpacing: .2,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 8,
                      color: theme.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// SHOWS SECTION
// =============================================================================
class ShowData {
  final String title, venue, date, time;
  final Color color;
  final String? imageUrl;
  const ShowData({
    required this.title,
    required this.venue,
    required this.date,
    required this.time,
    required this.color,
    this.imageUrl,
  });
}

class ShowsSection extends StatelessWidget {
  final AppTheme theme;
  const ShowsSection({super.key, required this.theme});

  static const _shows = [
    ShowData(
      title: 'Autumn Art Gala',
      venue: 'City Exhibition Hall',
      date: 'Mar 5, 2026',
      time: '10:00 AM',
      color: Color(0xFF1A2B3C),
      imageUrl:
          'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&q=80',
    ),
    ShowData(
      title: 'Innovation Expo',
      venue: 'Tech Convention Centre',
      date: 'Mar 12, 2026',
      time: '9:00 AM',
      color: Color(0xFF1A2B3C),
      imageUrl:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=400&q=80',
    ),
    ShowData(
      title: 'Craft & Culture Fair',
      venue: 'Heritage Grounds',
      date: 'Mar 20, 2026',
      time: '11:00 AM',
      color: Color(0xFF3B2A1A),
      imageUrl:
          'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=400&q=80',
    ),
    ShowData(
      title: 'Photography Showcase',
      venue: 'Modern Art Museum',
      date: 'Apr 2, 2026',
      time: '10:30 AM',
      color: Color(0xFF1A2E1A),
      imageUrl:
          'https://images.unsplash.com/photo-1471341971476-ae15ff5dd4ea?w=400&q=80',
    ),
    ShowData(
      title: 'Design Week 2026',
      venue: 'International Centre',
      date: 'Apr 15, 2026',
      time: '9:30 AM',
      color: Color(0xFF2A1A1A),
      imageUrl:
          'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=400&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: kSectionGap.h),
        SectionHeader(
          title: 'Shows',
          subtitle: 'Upcoming shows & performances',
          theme: theme,
          onTap: () {},
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 162.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: kH.w),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _shows.length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (_, i) => RepaintBoundary(
              child: ShowCard(show: _shows[i], theme: theme),
            ),
          ),
        ),
        SizedBox(height: 4.h),
      ],
    );
  }
}

class ShowCard extends StatefulWidget {
  final ShowData show;
  final AppTheme theme;
  const ShowCard({super.key, required this.show, required this.theme});

  @override
  State<ShowCard> createState() => _ShowCardState();
}

class _ShowCardState extends State<ShowCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: .95,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) => _ctrl.reverse(),
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          width: 170.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kCardRadius.r),
            boxShadow: [
              BoxShadow(
                color: widget.theme.shadowMd,
                blurRadius: 13,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(kCardRadius.r),
            child: Stack(
              children: [
                widget.show.imageUrl != null
                    ? ExploreNetworkImage(
                        imageUrl: widget.show.imageUrl!,
                        width: 170.w,
                        height: 162.h,
                        boxFit: BoxFit.contain,
                        fallbackColor: widget.show.color.withOpacity(.8),
                      )
                    : Container(
                        height: 162.h,
                        color: widget.show.color.withOpacity(.8),
                      ),
                Container(
                  height: 162.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(.78),
                      ],
                      stops: const [.2, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 7.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.38),
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Text(
                      widget.show.time,
                      style: TextStyle(
                        fontSize: 7.5.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 10.w,
                  right: 10.w,
                  bottom: 10.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.show.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 9,
                            color: Colors.white60,
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: Text(
                              widget.show.venue,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 8.5.sp,
                                color: Colors.white60,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 8.5,
                            color: Colors.white60,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            widget.show.date,
                            style: TextStyle(
                              fontSize: 8.5.sp,
                              color: Colors.white60,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
