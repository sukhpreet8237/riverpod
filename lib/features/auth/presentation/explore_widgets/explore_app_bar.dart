import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';

import 'explore_constants.dart';

// =============================================================================
// APP BAR
// =============================================================================
class ExploreAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isScrolled;
  final AppTheme theme;
  const ExploreAppBar({super.key, required this.isScrolled, required this.theme});

  @override
  Size get preferredSize => Size.fromHeight(60.h);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: isScrolled ? theme.bg.withOpacity(.94) : Colors.transparent,
        border: isScrolled
            ? Border(bottom: BorderSide(color: theme.border, width: .5))
            : null,
        boxShadow: isScrolled
            ? [BoxShadow(color: theme.shadow, blurRadius: 16, offset: const Offset(0, 3))]
            : null,
      ),
      child: ClipRRect(
        child: BackdropFilter(
          filter: isScrolled
              ? ImageFilter.blur(sigmaX: 18, sigmaY: 18)
              : ImageFilter.blur(sigmaX: 0, sigmaY: 0),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: kH.w, vertical: 8.h),
              child: Row(
                children: [
                  // Hamburger
                  Builder(
                    builder: (ctx) => GestureDetector(
                      onTap: () => Scaffold.of(ctx).openDrawer(),
                      child: AppBarButton(
                        theme: theme,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _menuLine(theme, 16.w),
                            SizedBox(height: 4.h),
                            _menuLine(theme, 10.w),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  // Logo
                  Expanded(
                    child: Row(
                      children: [
                        Image.asset(
                          theme.isDark ? 'assets/images/AppIcon.png' : 'assets/images/applogo.png',
                          height: 38.h,
                        ),
                        SizedBox(width: 5.w),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuLine(AppTheme t, double w) => Container(
      height: 1.6.h,
      width: w,
      decoration: BoxDecoration(
          color: t.textMain, borderRadius: BorderRadius.circular(1.r)));
}

class AppBarButton extends StatelessWidget {
  final AppTheme theme;
  final Widget child;
  const AppBarButton({super.key, required this.theme, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38.w,
      height: 38.w,
      decoration: BoxDecoration(
        color: theme.surfaceElevated,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: theme.border, width: .8),
        boxShadow: [
          BoxShadow(color: theme.shadow, blurRadius: 8, offset: const Offset(0, 2))
        ],
      ),
      child: child,
    );
  }
}
