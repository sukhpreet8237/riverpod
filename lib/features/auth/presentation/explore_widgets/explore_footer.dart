import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/why_exhibit_detail_screen.dart';

import 'explore_constants.dart';

// =============================================================================
// WHY EXHIBIT
// =============================================================================
class WhyExhibitCard extends StatelessWidget {
  final AppTheme theme;
  const WhyExhibitCard({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(kH.w, kSectionGap.h, kH.w, 0),
      child: Container(
        padding: EdgeInsets.all(22.w),
        decoration: BoxDecoration(
          color: AppThemeColors.primary,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
                color: AppThemeColors.primary.withOpacity(.2),
                blurRadius: 22,
                offset: const Offset(0, 9))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                  color: AppThemeColors.gold.withOpacity(.11),
                  borderRadius: BorderRadius.circular(4.r),
                  border: Border.all(
                      color: AppThemeColors.gold.withOpacity(.28),
                      width: .7)),
              child: Text('ABOUT ONEXHIB',
                  style: TextStyle(
                      fontSize: 7.5.sp,
                      fontWeight: FontWeight.w800,
                      color: AppThemeColors.gold,
                      letterSpacing: 1.6)),
            ),
            SizedBox(height: 12.h),
            Text('Discover World-Class\nExhibitions',
                style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.25,
                    letterSpacing: -.3)),
            SizedBox(height: 10.h),
            Text(
                'Your centralised platform to discover, explore, and participate in exhibitions worldwide.',
                style: TextStyle(
                    fontSize: 12.sp,
                    height: 1.7,
                    color: Colors.white.withOpacity(.55))),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () => Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (_, a, __) =>
                    const WhyExhibitDetailScreen(),
                    transitionsBuilder: (_, anim, __, child) =>
                        SlideTransition(
                          position: Tween(
                              begin: const Offset(1, 0),
                              end: Offset.zero)
                              .animate(CurvedAnimation(
                              parent: anim,
                              curve: Curves.easeOutCubic)),
                          child: child,
                        ),
                    transitionDuration: const Duration(milliseconds: 300),
                  )),
              child: Container(
                padding:
                EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(9.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Learn More',
                        style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: AppThemeColors.primary,
                            letterSpacing: .2)),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_forward_ios_rounded,
                        size: 8, color: AppThemeColors.primary),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// BOTTOM NAV
// =============================================================================
class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final AppTheme theme;
  final Function(int) onTap;
  const BottomNav({
    super.key,
    required this.selectedIndex,
    required this.theme,
    required this.onTap,
  });

  static const _items = [
    NavItem(icon: Icons.explore_outlined, active: Icons.explore_rounded, label: 'Explore'),
    NavItem(icon: Icons.location_on_outlined, active: Icons.location_on_rounded, label: 'Nearby'),
    NavItem(icon: Icons.bookmark_border_rounded, active: Icons.bookmark_rounded, label: 'Saved'),
    NavItem(icon: Icons.person_outline_rounded, active: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(top: BorderSide(color: theme.border, width: .5)),
        boxShadow: [
          BoxShadow(color: theme.shadow, blurRadius: 14, offset: const Offset(0, -3))
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
                _items.length,
                    (i) => NavTile(
                  item: _items[i],
                  selected: selectedIndex == i,
                  theme: theme,
                  onTap: () => onTap(i),
                )),
          ),
        ),
      ),
    );
  }
}

class NavItem {
  final IconData icon, active;
  final String label;
  const NavItem({required this.icon, required this.active, required this.label});
}

class NavTile extends StatefulWidget {
  final NavItem item;
  final bool selected;
  final AppTheme theme;
  final VoidCallback onTap;
  const NavTile({super.key, required this.item, required this.selected, required this.theme, required this.onTap});

  @override
  State<NavTile> createState() => _NavTileState();
}

class _NavTileState extends State<NavTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounce;
  late Animation<double> _bounceAnim;

  @override
  void initState() {
    super.initState();
    _bounce = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 380));
    _bounceAnim = Tween<double>(begin: 1.0, end: 1.18).animate(
        CurvedAnimation(parent: _bounce, curve: Curves.elasticOut));
  }

  @override
  void didUpdateWidget(NavTile old) {
    super.didUpdateWidget(old);
    if (widget.selected && !old.selected) _bounce.forward(from: 0);
  }

  @override
  void dispose() {
    _bounce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 52.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 230),
              curve: Curves.easeOutCubic,
              width: widget.selected ? 44.w : 32.w,
              height: 31.h,
              decoration: BoxDecoration(
                color: widget.selected
                    ? widget.theme.primary.withOpacity(.08)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10.r),
                border: widget.selected
                    ? Border.all(
                    color: widget.theme.primary.withOpacity(.13), width: .7)
                    : null,
              ),
              child: Center(
                child: AnimatedBuilder(
                  animation: _bounceAnim,
                  builder: (_, child) => Transform.scale(
                    scale: widget.selected ? _bounceAnim.value : 1.0,
                    child: child,
                  ),
                  child: Icon(
                    widget.selected ? widget.item.active : widget.item.icon,
                    size: 19,
                    color: widget.selected
                        ? widget.theme.primary
                        : widget.theme.textMuted,
                  ),
                ),
              ),
            ),
            SizedBox(height: 2.h),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: 8.5.sp,
                fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w500,
                color: widget.selected
                    ? widget.theme.primary
                    : widget.theme.textMuted,
              ),
              child: Text(widget.item.label),
            ),
            SizedBox(height: 3.h),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              width: widget.selected ? 4.w : 0,
              height: widget.selected ? 4.w : 0,
              decoration: BoxDecoration(
                  color: AppThemeColors.gold, shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SHIMMER LOADER
// =============================================================================
class ShimmerLoader extends StatelessWidget {
  final AppTheme theme;
  final AnimationController controller;
  const ShimmerLoader({super.key, required this.theme, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        final g = LinearGradient(
          colors: [theme.divider, theme.surfaceElevated, theme.divider],
          stops: [
            (controller.value - .3).clamp(0.0, 1.0),
            controller.value.clamp(0.0, 1.0),
            (controller.value + .3).clamp(0.0, 1.0),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        );
        return Padding(
          padding: EdgeInsets.fromLTRB(kH.w, 20.h, kH.w, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 72.h),
              _sb(30.h, 160.w, g),
              SizedBox(height: 20.h),
              _sb(48.h, double.infinity, g),
              SizedBox(height: 20.h),
              _sb(210.h, double.infinity, g),
              SizedBox(height: 20.h),
              _sb(96.h, double.infinity, g),
              SizedBox(height: 20.h),
              _sb(136.h, double.infinity, g),
            ],
          ),
        );
      },
    );
  }

  Widget _sb(double h, double w, LinearGradient g) => Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
          gradient: g, borderRadius: BorderRadius.circular(13.r)));
}
