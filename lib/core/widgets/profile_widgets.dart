// ============================================================
//  profile_widgets.dart
//  Path: lib/features/profile/widgets/profile_widgets.dart
//
//  All small, reusable building blocks used by ProfileScreen
//  and the two bottom sheets.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';

// ──────────────────────────────────────────────────────────
// HERO HEADER  (SliverAppBar background)
// ──────────────────────────────────────────────────────────
class ProfileHeroHeader extends StatelessWidget {
  final UserModel user;
  const ProfileHeroHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    // Build initials: "John Doe" → "JD",  "Alice" → "A"
    final initials = user.name.trim().isNotEmpty
        ? user.name.trim().split(' ').map((e) => e[0].toUpperCase()).take(2).join()
        : '?';

    return Container(
      decoration: BoxDecoration(gradient: theme.navyGradient),
      child: Stack(
        children: [
          // Decorative gold glow — top right
          Positioned(
            top: -40.h, right: -40.w,
            child: _glowCircle(180.w, theme.accentGold, 0.15),
          ),
          // Decorative gold glow — bottom left
          Positioned(
            bottom: 30.h, left: -20.w,
            child: _glowCircle(100.w, theme.accentGoldLight, 0.08),
          ),

          // Main content
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 32.h),

                // App logo pill
                Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: theme.accentGold.withOpacity(0.5), width: 1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.layers_outlined,
                          color: theme.accentGold, size: 14.sp),
                      SizedBox(width: 6.w),
                      Text(
                        'ONEXHIB',
                        style: TextStyle(
                          color: theme.accentGold,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.5,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                // Avatar with gold ring
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [theme.accentGold, theme.accentGoldLight],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.accentGold.withOpacity(0.35),
                        blurRadius: 20,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 40.r,
                    backgroundColor: theme.primary,
                    child: Text(
                      initials,
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w700,
                        color: theme.accentGoldLight,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 12.h),

                Text(user.name,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3)),

                SizedBox(height: 4.h),

                Text(user.email,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 13.sp)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _glowCircle(double size, Color color, double opacity) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(
          colors: [color.withOpacity(opacity), Colors.transparent]),
    ),
  );
}

// ──────────────────────────────────────────────────────────
// SECTION CARD  (white rounded container)
// ──────────────────────────────────────────────────────────
class ProfileSectionCard extends StatelessWidget {
  final List<Widget> children;
  const ProfileSectionCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
              color: theme.primary.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(children: children),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SECTION LABEL  (e.g. "ACCOUNT SETTINGS")
// ──────────────────────────────────────────────────────────
class ProfileSectionLabel extends StatelessWidget {
  final String label;
  const ProfileSectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(left: 4.w),
    child: Text(
      label.toUpperCase(),
      style: TextStyle(
        fontSize: 11.sp,
        color: context.appTheme.textMuted,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.8,
      ),
    ),
  );
}

// ──────────────────────────────────────────────────────────
// INFO TILE  (read-only row: icon + label + value)
// ──────────────────────────────────────────────────────────
class ProfileInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const ProfileInfoTile(
      {super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          _iconBox(theme, icon),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 11.sp,
                      color: theme.textMuted,
                      fontWeight: FontWeight.w500)),
              SizedBox(height: 2.h),
              Text(value,
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: theme.textMain,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _iconBox(AppTheme theme, IconData icon) => Container(
    width: 36.w,
    height: 36.w,
    decoration: BoxDecoration(
      color: theme.surfaceAlt,
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: Icon(icon, color: theme.primaryAccent, size: 18.sp),
  );
}

// ──────────────────────────────────────────────────────────
// ACTION TILE  (tappable row that opens a bottom sheet)
// ──────────────────────────────────────────────────────────
class ProfileActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const ProfileActionTile(
      {super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Container(
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [theme.primary, theme.primaryLight]),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: theme.accentGoldLight, size: 18.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: theme.textMain,
                      fontWeight: FontWeight.w600)),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14.sp, color: theme.textMuted),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// COMPLETION TILE  (tappable row showing profile-completion %)
// ──────────────────────────────────────────────────────────
class ProfileCompletionTile extends StatelessWidget {
  final double completionRatio; // 0.0 – 1.0
  final VoidCallback onTap;
  const ProfileCompletionTile(
      {super.key, required this.completionRatio, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final isComplete = completionRatio >= 1.0;
    final pct = (completionRatio * 100).round();
    final accent = isComplete ? theme.sage : theme.accentGold;

    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [theme.primary, theme.primaryLight]),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                      isComplete
                          ? Icons.verified_rounded
                          : Icons.person_pin_circle_outlined,
                      color: theme.accentGoldLight,
                      size: 18.sp),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    isComplete ? 'Profile Complete' : 'Complete Your Profile',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: theme.textMain,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text('$pct%',
                      style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w800,
                          color: accent)),
                ),
                SizedBox(width: 6.w),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 14.sp, color: theme.textMuted),
              ],
            ),
            SizedBox(height: 10.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: LinearProgressIndicator(
                value: completionRatio,
                minHeight: 6.h,
                backgroundColor: theme.surfaceAlt,
                valueColor: AlwaysStoppedAnimation(accent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// CARD DIVIDER
// ──────────────────────────────────────────────────────────
class ProfileCardDivider extends StatelessWidget {
  const ProfileCardDivider({super.key});

  @override
  Widget build(BuildContext context) =>
      Divider(height: 1, thickness: 1, color: context.appTheme.border, indent: 52.w);
}

// ──────────────────────────────────────────────────────────
// LOGOUT BUTTON
// ──────────────────────────────────────────────────────────
class ProfileLogoutButton extends StatelessWidget {
  final VoidCallback onTap;
  const ProfileLogoutButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16.r),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: context.appTheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFFFE0E0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.logout_rounded,
              color: const Color(0xFFD94F4F), size: 20.sp),
          SizedBox(width: 8.w),
          Text('Logout',
              style: TextStyle(
                  fontSize: 15.sp,
                  color: const Color(0xFFD94F4F),
                  fontWeight: FontWeight.w700)),
          SizedBox(height: 0.01.h),
        ],
      ),
    ),
  );
}

// ──────────────────────────────────────────────────────────
// SHEET TEXT FIELD  (used inside bottom sheets)
// ──────────────────────────────────────────────────────────
class SheetTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onTogglePassword;
  final String? errorText;
  final TextInputType? keyboardType;

  const SheetTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword         = false,
    this.isPasswordVisible  = false,
    this.onTogglePassword,
    this.errorText,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 12.sp,
                color: theme.textSecondary,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.4)),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          obscureText: isPassword && !isPasswordVisible,
          keyboardType: keyboardType,
          style: TextStyle(
              fontSize: 14.sp,
              color: theme.textMain,
              fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
            TextStyle(color: theme.textMuted, fontSize: 13.sp),
            prefixIcon:
            Icon(icon, color: theme.primaryAccent, size: 18.sp),
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: theme.textMuted,
                  size: 18.sp),
              onPressed: onTogglePassword,
            )
                : null,
            errorText: errorText,
            filled: true,
            fillColor: theme.surface,
            contentPadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: theme.border)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: theme.border)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                    color: theme.primaryAccent, width: 1.5)),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide:
                const BorderSide(color: Color(0xFFD94F4F))),
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────
// GOLD/NAVY ACTION BUTTON  (primary CTA inside sheets)
// ──────────────────────────────────────────────────────────
class ProfileGoldButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final VoidCallback? onPressed;

  const ProfileGoldButton({
    super.key,
    required this.text,
    this.isLoading = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 52.h,
        decoration: BoxDecoration(
          gradient: isLoading
              ? LinearGradient(colors: [
            theme.accentGold.withOpacity(0.5),
            theme.accentGoldLight.withOpacity(0.5),
          ])
              : LinearGradient(
              colors: [theme.primary, theme.primaryLight]),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: isLoading
              ? []
              : [
            BoxShadow(
                color: theme.primary.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 5))
          ],
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
              width: 22.w,
              height: 22.w,
              child: const CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white))
              : ShaderMask(
            shaderCallback: (b) => LinearGradient(
              colors: [theme.accentGold, theme.accentGoldLight],
            ).createShader(b),
            child: Text(
              text,
              style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5),
            ),
          ),
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SHEET BASE WRAPPER  (shared chrome for bottom sheets)
// ──────────────────────────────────────────────────────────
class ProfileSheetBase extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget body;
  final IconData icon;

  const ProfileSheetBase({
    super.key,
    required this.title,
    required this.subtitle,
    required this.body,
    this.icon = Icons.edit_outlined,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      margin: EdgeInsets.only(top: 60.h),
      decoration: BoxDecoration(
        color: theme.bg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12.h),

          // Drag handle
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
                color: theme.border,
                borderRadius: BorderRadius.circular(2.r)),
          ),

          SizedBox(height: 20.h),

          // Header row
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [theme.primary, theme.primaryLight]),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(icon,
                      color: theme.accentGoldLight, size: 20.sp),
                ),
                SizedBox(width: 14.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(
                            fontSize: 18.sp,
                            color: theme.textMain,
                            fontWeight: FontWeight.w800)),
                    Text(subtitle,
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: theme.textSecondary)),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),
          Divider(height: 1, color: theme.border),
          SizedBox(height: 20.h),

          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                  24.w,
                  0,
                  24.w,
                  MediaQuery.of(context).viewInsets.bottom +
                      MediaQuery.of(context).padding.bottom +
                      24.h),
              child: body,
            ),
          ),
        ],
      ),
    );
  }
}