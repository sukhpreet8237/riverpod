import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';

// =============================================================================
// Shared "premium" building blocks — navy/gold luxury language used across
// exhibition, company and product detail/list screens for a consistent,
// eye-catching look.
// =============================================================================

/// Small pill-shaped chip — dates, category, nature, venue…
class PremiumChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final double? maxWidth;

  const PremiumChip({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: maxWidth != null ? BoxConstraints(maxWidth: maxWidth!) : null,
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withOpacity(0.25), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          SizedBox(width: 5.w),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small gold-on-navy solid badge — e.g. "MANUFACTURER", "LIVE"
class SolidBadge extends StatelessWidget {
  final String label;
  final Color? color;
  const SolidBadge({super.key, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? context.appTheme.primary;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: resolvedColor,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(color: resolvedColor.withOpacity(0.35), blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 10.sp,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

/// A soft, glowing gold price tag — used on product cards/hero.
class PriceTag extends StatelessWidget {
  final String amount;
  const PriceTag({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        gradient: theme.goldGradient,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(color: theme.accentGold.withOpacity(0.45), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Text(
        amount,
        style: TextStyle(
          color: theme.primary,
          fontWeight: FontWeight.w800,
          fontSize: 11.sp,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

/// Pulsing dot for "live" style badges.
class PulseDot extends StatefulWidget {
  final Color color;
  const PulseDot({super.key, required this.color});

  @override
  State<PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<PulseDot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          color: widget.color.withOpacity(_anim.value),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// Gold-accented section header — icon badge + title + underline / trailing.
class PremiumSectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;

  const PremiumSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            gradient: theme.navyGradient,
            borderRadius: BorderRadius.circular(9.r),
          ),
          child: Icon(icon, color: Colors.white, size: 15),
        ),
        SizedBox(width: 10.w),
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: theme.primaryAccent,
            ),
          ),
        ),
        SizedBox(width: 10.w),
        if (trailing != null)
          trailing!
        else
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(gradient: theme.goldGradient),
            ),
          ),
      ],
    );
  }
}

/// Compact gold pill "View All" button used to open a full listing screen.
class ViewAllPill extends StatelessWidget {
  final VoidCallback onTap;
  const ViewAllPill({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: context.appTheme.primary,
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
            const Icon(Icons.arrow_forward_ios_rounded, size: 8, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

/// Reusable glassy floating top bar for detail screens (hero-backed).
class PremiumFloatingTopBar extends StatelessWidget {
  final double scrollOpacity;
  final String title;
  final VoidCallback onBack;
  final List<Widget> actions;

  const PremiumFloatingTopBar({
    super.key,
    required this.scrollOpacity,
    required this.title,
    required this.onBack,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: scrollOpacity > 0.05
              ? LinearGradient(
                  colors: [
                    theme.primary.withOpacity(scrollOpacity),
                    theme.accent.withOpacity(scrollOpacity),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          boxShadow: scrollOpacity > 0.6
              ? [
                  BoxShadow(
                    color: theme.primary.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              children: [
                PremiumNavButton(icon: Icons.arrow_back_ios_new_rounded, onTap: onBack),
                Expanded(
                  child: AnimatedOpacity(
                    opacity: scrollOpacity.clamp(0.0, 1.0),
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),
                Row(mainAxisSize: MainAxisSize.min, children: actions),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PremiumNavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const PremiumNavButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.14),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.25), width: 1),
        ),
        child: Icon(icon, color: Colors.white, size: 15.sp),
      ),
    );
  }
}

class PremiumNavButtonCustom extends StatelessWidget {
  final Widget child;
  const PremiumNavButtonCustom({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1),
      ),
      child: Center(child: child),
    );
  }
}

/// Info card: left accent bar + icon + title/value (dates, address, nature…)
class PremiumInfoCard extends StatelessWidget {
  final Color accentColor;
  final IconData icon;
  final String title;
  final String value;

  const PremiumInfoCard({
    super.key,
    required this.accentColor,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: theme.cardBg,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 4.w,
            height: 58.h,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14.r),
                bottomLeft: Radius.circular(14.r),
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.09),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: accentColor, size: 18),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 14.w),
        ],
      ),
    );
  }
}

/// Tappable action card (email / phone / website) with a trailing chevron.
class PremiumActionCard extends StatelessWidget {
  final Color accentColor;
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  const PremiumActionCard({
    super.key,
    required this.accentColor,
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        decoration: BoxDecoration(
          color: theme.cardBg,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: theme.border, width: 1),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 4.w,
              height: 58.h,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(14.r),
                  bottomLeft: Radius.circular(14.r),
                ),
              ),
            ),
            SizedBox(width: 14.w),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.09),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: accentColor, size: 18),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 12, color: theme.textSecondary),
            SizedBox(width: 14.w),
          ],
        ),
      ),
    );
  }
}

/// Loading / error / empty placeholders sharing the premium palette.
class PremiumLoader extends StatelessWidget {
  const PremiumLoader({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 32,
        height: 32,
        child: CircularProgressIndicator(strokeWidth: 2.5, color: context.appTheme.accentGold),
      ),
    );
  }
}

class PremiumEmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  const PremiumEmptyState({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: theme.textSecondary),
          SizedBox(height: 10.h),
          Text(
            message,
            style: TextStyle(fontSize: 12.5.sp, color: theme.textSecondary),
          ),
        ],
      ),
    );
  }
}
