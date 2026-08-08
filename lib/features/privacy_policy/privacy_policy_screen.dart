import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/privacy_policy/privacy_policy_model.dart';
import 'package:riverpod_sm_practise/features/privacy_policy/privacy_policy_viewmodel.dart';

class PrivacyPolicyScreen extends ConsumerWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final policyAsync = ref.watch(privacyPolicyProvider);
    final theme = context.appTheme;

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: theme.bg,
      body: policyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline_rounded,
                    color: theme.accentGold, size: 48.sp),
                SizedBox(height: 16.h),
                Text(
                  'Could not load privacy policy.\nPlease check your connection.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: theme.textMain),
                ),
                SizedBox(height: 8.h),
                Text(
                  err.toString(),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.sp, color: theme.textMuted),
                ),
                SizedBox(height: 16.h),
                ElevatedButton.icon(
                  onPressed: () => ref.invalidate(privacyPolicyProvider),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        data: (policy) => CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [

            // ═══════════════════════════════════════════════
            // HERO SLIVER APP BAR
            // ═══════════════════════════════════════════════
            SliverAppBar(
              expandedHeight: 260.h,
              pinned: true,
              backgroundColor: theme.primary,
              leading: Padding(
                padding: EdgeInsets.all(8.w),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.25),
                        width: 1,
                      ),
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
                background: _HeroSection(),
              ),
            ),

            // ═══════════════════════════════════════════════
            // BODY CONTENT
            // ═══════════════════════════════════════════════
            SliverToBoxAdapter(
              child: Column(
                children: [
                  _IntroCard(policy: policy),
                  SizedBox(height: 8.h),
                  _QuickInfoStrip(),
                  SizedBox(height: 24.h),

                  // Section heading label
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Row(
                      children: [
                        Container(
                          width: 3.w,
                          height: 18.h,
                          decoration: BoxDecoration(
                            gradient: theme.goldGradient,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          "POLICY DETAILS",
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w800,
                            color: theme.textMuted,
                            letterSpacing: 2.0,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Policy sections from API
                  ...policy.sections.asMap().entries.map((entry) {
                    return _PolicySection(
                      index: entry.key,
                      section: entry.value,
                      isLast: entry.key == policy.sections.length - 1,
                    );
                  }),

                  SizedBox(height: 24.h),
                  _ContactCard(),
                  SizedBox(height: 40.h),
                  _Footer(policy: policy),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// HERO SECTION  (unchanged)
// ═══════════════════════════════════════════════════════════
class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(gradient: theme.navyGradient),
      child: Stack(
        children: [
          Positioned(
            top: -40, right: -40,
            child: Container(
              width: 180.w, height: 180.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04),
              ),
            ),
          ),
          Positioned(
            bottom: -20, left: -30,
            child: Container(
              width: 140.w, height: 140.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.accentGold.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            top: 60, left: 20,
            child: Container(
              width: 60.w, height: 60.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.03),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24.w, 50.h, 24.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 56.w, height: 56.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.10),
                      border: Border.all(
                        color: theme.accentGold.withOpacity(0.5), width: 1.5,
                      ),
                    ),
                    child: Icon(Icons.shield_rounded,
                        color: theme.accentGold, size: 26.sp),
                  ),
                  SizedBox(height: 16.h),
                  Text("Privacy",
                      style: TextStyle(
                        fontSize: 32.sp, fontWeight: FontWeight.w800,
                        color: Colors.white, height: 1.1, letterSpacing: -0.5,
                      )),
                  Text("Policy",
                      style: TextStyle(
                        fontSize: 32.sp, fontWeight: FontWeight.w800,
                        color: theme.accentGold, height: 1.1, letterSpacing: -0.5,
                      )),
                  SizedBox(height: 10.h),
                  Container(
                    width: 48.w, height: 2,
                    decoration: BoxDecoration(gradient: theme.goldGradient),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Onexhib — Your data, handled with care.",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.white.withOpacity(0.60),
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// INTRO CARD — now uses dynamic title + effectiveDate
// ═══════════════════════════════════════════════════════════
class _IntroCard extends StatelessWidget {
  final PrivacyPolicyModel policy;
  const _IntroCard({required this.policy});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 0),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: theme.accentGold.withOpacity(0.08),
            blurRadius: 20, offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w, height: 40.w,
                decoration: BoxDecoration(
                  gradient: theme.navyGradient,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: Image.asset(
                    "assets/images/AppIcon.png",
                    width: 28.w, height: 28.w, fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.shield_rounded,
                      color: theme.accentGold, size: 20.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      policy.subTitle.isNotEmpty ? policy.subTitle : policy.title,
                      style: TextStyle(
                        fontSize: 14.sp, fontWeight: FontWeight.w700,
                        color: theme.primaryAccent,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_rounded,
                            size: 10.sp, color: theme.accentGold),
                        SizedBox(width: 4.w),
                        Text(
                          "Effective: ${policy.effectiveDate}",
                          style: TextStyle(
                              fontSize: 10.sp, color: theme.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            height: 1,
            decoration: BoxDecoration(gradient: theme.goldGradient),
          ),
          SizedBox(height: 14.h),
          Text(
            "Welcome to Onexhib. Your privacy is very important to us. "
                "This Privacy Policy explains how we collect, use, store, "
                "and protect your information when you use our mobile application.",
            style: TextStyle(fontSize: 12.sp, height: 1.7, color: theme.textMain),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// QUICK INFO STRIP  (unchanged)
// ═══════════════════════════════════════════════════════════
class _QuickInfoStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: theme.primary.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _QuickInfoItem(icon: Icons.lock_rounded, label: "Secure", sub: "Encrypted"),
          _Divider(),
          _QuickInfoItem(icon: Icons.visibility_off_rounded, label: "Private", sub: "Not Sold"),
          _Divider(),
          _QuickInfoItem(icon: Icons.verified_user_rounded, label: "GDPR", sub: "Compliant"),
          _Divider(),
          _QuickInfoItem(icon: Icons.support_agent_rounded, label: "Support", sub: "24/7"),
        ],
      ),
    );
  }
}

class _QuickInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  const _QuickInfoItem({required this.icon, required this.label, required this.sub});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      children: [
        Container(
          width: 36.w, height: 36.w,
          decoration: BoxDecoration(
            color: theme.accentGold.withOpacity(0.10),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 16.sp, color: theme.accentGold),
        ),
        SizedBox(height: 5.h),
        Text(label,
            style: TextStyle(
                fontSize: 10.sp, fontWeight: FontWeight.w700,
                color: theme.primaryAccent)),
        Text(sub,
            style: TextStyle(fontSize: 8.5.sp, color: theme.textMuted)),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 40.h, color: context.appTheme.border);
}

// ═══════════════════════════════════════════════════════════
// POLICY SECTION CARD  (unchanged)
// ═══════════════════════════════════════════════════════════
class _PolicySection extends StatefulWidget {
  final int index;
  final PrivacySection section;
  final bool isLast;
  const _PolicySection({required this.index, required this.section, required this.isLast});

  @override
  State<_PolicySection> createState() => _PolicySectionState();
}

class _PolicySectionState extends State<_PolicySection>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late AnimationController _ctrl;
  late Animation<double> _rotate;
  late Animation<double> _fade;

  static const _icons = [
    Icons.info_outline_rounded, Icons.tune_rounded, Icons.share_rounded,
    Icons.security_rounded, Icons.person_outline_rounded,
    Icons.child_friendly_rounded, Icons.link_rounded,
    Icons.update_rounded, Icons.contact_mail_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 280));
    _rotate = Tween<double>(begin: 0, end: 0.5)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _ctrl.forward() : _ctrl.reverse();
  }

  IconData get _sectionIcon =>
      widget.index < _icons.length ? _icons[widget.index] : Icons.article_outlined;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 12.h),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: _expanded ? theme.accentGold.withOpacity(0.4) : theme.border,
          width: _expanded ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _expanded
                ? theme.accentGold.withOpacity(0.08)
                : Colors.black.withOpacity(0.04),
            blurRadius: _expanded ? 16 : 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: _toggle,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Container(
                    width: 38.w, height: 38.w,
                    decoration: BoxDecoration(
                      gradient: _expanded
                          ? theme.navyGradient
                          : LinearGradient(colors: [
                        theme.surfaceAlt,
                        theme.surfaceAlt
                      ]),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(_sectionIcon, size: 17.sp,
                        color: _expanded ? theme.accentGold : theme.textSecondary),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      widget.section.heading,
                      style: TextStyle(
                        fontSize: 12.5.sp, fontWeight: FontWeight.w700,
                        color: _expanded ? theme.primaryAccent : theme.textMain,
                        height: 1.3,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  RotationTransition(
                    turns: _rotate,
                    child: Container(
                      width: 28.w, height: 28.w,
                      decoration: BoxDecoration(
                        color: _expanded
                            ? theme.accentGold.withOpacity(0.12)
                            : theme.surfaceAlt,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.keyboard_arrow_down_rounded,
                          size: 18.sp,
                          color: _expanded ? theme.accentGold : theme.textMuted),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizeTransition(
            sizeFactor: _fade,
            child: FadeTransition(
              opacity: _fade,
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    height: 1,
                    decoration: BoxDecoration(gradient: theme.goldGradient),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
                    child: Text(
                      widget.section.content,
                      style: TextStyle(
                          fontSize: 12.sp, height: 1.75,
                          color: theme.textMain),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// CONTACT CARD  (unchanged)
// ═══════════════════════════════════════════════════════════
class _ContactCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: theme.navyGradient,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: theme.primary.withOpacity(0.30),
            blurRadius: 20, offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20, top: -20,
            child: Container(
              width: 100.w, height: 100.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: theme.accentGold.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(Icons.contact_support_rounded,
                        color: theme.accentGold, size: 20.sp),
                  ),
                  SizedBox(width: 12.w),
                  Text("Contact Us",
                      style: TextStyle(
                          fontSize: 16.sp, fontWeight: FontWeight.w700,
                          color: Colors.white)),
                ],
              ),
              SizedBox(height: 16.h),
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    theme.accentGold.withOpacity(0.6),
                    Colors.transparent,
                  ]),
                ),
              ),
              SizedBox(height: 14.h),
              _ContactRow(icon: Icons.email_outlined,
                  label: "Email", value: "onexhib@gmail.com"),
              SizedBox(height: 10.h),
              _ContactRow(icon: Icons.business_outlined,
                  label: "Company", value: "Sem Group"),
              SizedBox(height: 10.h),
              _ContactRow(
                icon: Icons.location_on_outlined,
                label: "Address",
                value: "10-A, Link Rd, near partap chowk,\nLudhiana, Punjab 141001",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ContactRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 14.sp, color: context.appTheme.accentGold),
        SizedBox(width: 10.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextStyle(
                    fontSize: 9.sp, color: Colors.white.withOpacity(0.50),
                    letterSpacing: 0.8, fontWeight: FontWeight.w600)),
            SizedBox(height: 1.h),
            Text(value,
                style: TextStyle(
                    fontSize: 11.sp, color: Colors.white.withOpacity(0.90),
                    height: 1.5)),
          ],
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════
// FOOTER  (unchanged)
// ═══════════════════════════════════════════════════════════
class _Footer extends StatelessWidget {
  final PrivacyPolicyModel policy;
  const _Footer({required this.policy});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: Container(
            height: 1,
            decoration: BoxDecoration(gradient: theme.goldGradient),
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          width: 40.w, height: 40.w,
          decoration: BoxDecoration(
            gradient: theme.navyGradient,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              "assets/images/AppIcon.png",
              width: 26.w, height: 26.w, fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(
                Icons.shield_rounded, color: theme.accentGold, size: 18.sp,
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Text("ONEXHIB",
            style: TextStyle(
                fontSize: 11.sp, fontWeight: FontWeight.w800,
                color: theme.primaryAccent, letterSpacing: 3.0)),
        SizedBox(height: 4.h),
        Text("© 2026 Sem Group. All rights reserved.",
            style: TextStyle(fontSize: 10.sp, color: theme.textMuted)),
        SizedBox(height: 4.h),
        Text("Last updated: ${policy.effectiveDate}",
            style: TextStyle(fontSize: 9.sp, color: theme.textMuted)),
      ],
    );
  }
}









// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/features/privacy_policy/privacy_policy_viewmodel.dart';
//
// class PrivacyPolicyScreen extends ConsumerWidget {
//   const PrivacyPolicyScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final policy = ref.watch(privacyPolicyProvider);
//
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.light,
//     ));
//
//     return Scaffold(
//       backgroundColor: AppColorsNew.background,
//       body: CustomScrollView(
//         physics: const BouncingScrollPhysics(),
//         slivers: [
//
//           // ═══════════════════════════════════════════════
//           // HERO SLIVER APP BAR
//           // ═══════════════════════════════════════════════
//           SliverAppBar(
//             expandedHeight: 260.h,
//             pinned: true,
//             backgroundColor: AppColorsNew.primary,
//             leading: Padding(
//               padding: EdgeInsets.all(8.w),
//               child: GestureDetector(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.12),
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                       width: 1,
//                     ),
//                   ),
//                   child: Icon(
//                     Icons.arrow_back_ios_new_rounded,
//                     color: Colors.white,
//                     size: 15.sp,
//                   ),
//                 ),
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               background: _HeroSection(),
//             ),
//           ),
//
//           // ═══════════════════════════════════════════════
//           // BODY CONTENT
//           // ═══════════════════════════════════════════════
//           SliverToBoxAdapter(
//             child: Column(
//               children: [
//
//                 // ── Intro card ──────────────────────────
//                 _IntroCard(policy: policy),
//
//                 SizedBox(height: 8.h),
//
//                 // ── Quick info strip ─────────────────────
//                 _QuickInfoStrip(),
//
//                 SizedBox(height: 24.h),
//
//                 // ── Section heading ──────────────────────
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 20.w),
//                   child: Row(
//                     children: [
//                       Container(
//                         width: 3.w,
//                         height: 18.h,
//                         decoration: BoxDecoration(
//                           gradient: AppColorsNew.goldGradient,
//                           borderRadius: BorderRadius.circular(2),
//                         ),
//                       ),
//                       SizedBox(width: 10.w),
//                       Text(
//                         "POLICY DETAILS",
//                         style: TextStyle(
//                           fontSize: 10.sp,
//                           fontWeight: FontWeight.w800,
//                           color: AppColorsNew.textMuted,
//                           letterSpacing: 2.0,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 SizedBox(height: 16.h),
//
//                 // ── Policy sections ──────────────────────
//                 ...policy.sections.asMap().entries.map((entry) {
//                   return _PolicySection(
//                     index: entry.key,
//                     section: entry.value,
//                     isLast: entry.key == policy.sections.length - 1,
//                   );
//                 }).toList(),
//
//                 SizedBox(height: 24.h),
//
//                 // ── Contact card ─────────────────────────
//                 _ContactCard(),
//
//                 SizedBox(height: 40.h),
//
//                 // ── Footer ───────────────────────────────
//                 _Footer(policy: policy),
//
//                 SizedBox(height: 30.h),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ═══════════════════════════════════════════════════════════
// // HERO SECTION
// // ═══════════════════════════════════════════════════════════
// class _HeroSection extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: AppColorsNew.navyGradient,
//       ),
//       child: Stack(
//         children: [
//
//           // ── Decorative circles ───────────────────────
//           Positioned(
//             top: -40,
//             right: -40,
//             child: Container(
//               width: 180.w,
//               height: 180.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.04),
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: -20,
//             left: -30,
//             child: Container(
//               width: 140.w,
//               height: 140.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: AppColorsNew.gold.withOpacity(0.06),
//               ),
//             ),
//           ),
//           Positioned(
//             top: 60,
//             left: 20,
//             child: Container(
//               width: 60.w,
//               height: 60.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.03),
//               ),
//             ),
//           ),
//
//           // ── Content ──────────────────────────────────
//           SafeArea(
//             child: Padding(
//               padding: EdgeInsets.fromLTRB(24.w, 50.h, 24.w, 24.h),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//
//                   // Shield icon with gold ring
//                   Container(
//                     width: 56.w,
//                     height: 56.w,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white.withOpacity(0.10),
//                       border: Border.all(
//                         color: AppColorsNew.gold.withOpacity(0.5),
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Icon(
//                       Icons.shield_rounded,
//                       color: AppColorsNew.gold,
//                       size: 26.sp,
//                     ),
//                   ),
//
//                   SizedBox(height: 16.h),
//
//                   // Title
//                   Text(
//                     "Privacy",
//                     style: TextStyle(
//                       fontSize: 32.sp,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.white,
//                       height: 1.1,
//                       letterSpacing: -0.5,
//                     ),
//                   ),
//                   Text(
//                     "Policy",
//                     style: TextStyle(
//                       fontSize: 32.sp,
//                       fontWeight: FontWeight.w800,
//                       color: AppColorsNew.gold,
//                       height: 1.1,
//                       letterSpacing: -0.5,
//                     ),
//                   ),
//
//                   SizedBox(height: 10.h),
//
//                   // Gold underline rule
//                   Container(
//                     width: 48.w,
//                     height: 2,
//                     decoration: const BoxDecoration(
//                       gradient: AppColorsNew.goldGradient,
//                     ),
//                   ),
//
//                   SizedBox(height: 10.h),
//
//                   Text(
//                     "Onexhib — Your data, handled with care.",
//                     style: TextStyle(
//                       fontSize: 11.sp,
//                       color: Colors.white.withOpacity(0.60),
//                       letterSpacing: 0.2,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ═══════════════════════════════════════════════════════════
// // INTRO CARD
// // ═══════════════════════════════════════════════════════════
// class _IntroCard extends StatelessWidget {
//   final dynamic policy;
//   const _IntroCard({required this.policy});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 0),
//       padding: EdgeInsets.all(20.w),
//       decoration: BoxDecoration(
//         color: AppColorsNew.surface,
//         borderRadius: BorderRadius.circular(18.r),
//         boxShadow: [
//           BoxShadow(
//             color: AppColorsNew.gold.withOpacity(0.08),
//             blurRadius: 20,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           Row(
//             children: [
//               // App logo placeholder
//               Container(
//                 width: 40.w,
//                 height: 40.w,
//                 decoration: BoxDecoration(
//                   gradient: AppColorsNew.navyGradient,
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 child: Center(
//                   child: Image.asset(
//                     "assets/images/AppIcon.png",
//                     width: 28.w,
//                     height: 28.w,
//                     fit: BoxFit.contain,
//                     errorBuilder: (_, __, ___) => Icon(
//                       Icons.shield_rounded,
//                       color: AppColorsNew.gold,
//                       size: 100.sp,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 12.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       policy.title,
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w700,
//                         color: AppColorsNew.primary,
//                       ),
//                     ),
//                     SizedBox(height: 2.h),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.calendar_today_rounded,
//                           size: 10.sp,
//                           color: AppColorsNew.gold,
//                         ),
//                         SizedBox(width: 4.w),
//                         Text(
//                           "Effective: ${policy.effectiveDate}",
//                           style: TextStyle(
//                             fontSize: 10.sp,
//                             color: AppColorsNew.textLight,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//
//           SizedBox(height: 16.h),
//
//           Container(
//             height: 1,
//             decoration: const BoxDecoration(
//               gradient: AppColorsNew.goldGradient,
//             ),
//           ),
//
//           SizedBox(height: 14.h),
//
//           Text(
//             "Welcome to Onexhib. Your privacy is very important to us. "
//                 "This Privacy Policy explains how we collect, use, store, "
//                 "and protect your information when you use our mobile application.",
//             style: TextStyle(
//               fontSize: 12.sp,
//               height: 1.7,
//               color: AppColorsNew.textDark,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ═══════════════════════════════════════════════════════════
// // QUICK INFO STRIP
// // ═══════════════════════════════════════════════════════════
// class _QuickInfoStrip extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
//       padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
//       decoration: BoxDecoration(
//         color: AppColorsNew.primary.withOpacity(0.04),
//         borderRadius: BorderRadius.circular(14.r),
//         border: Border.all(
//           color: AppColorsNew.border,
//           width: 1,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           _QuickInfoItem(
//             icon: Icons.lock_rounded,
//             label: "Secure",
//             sub: "Encrypted",
//           ),
//           _Divider(),
//           _QuickInfoItem(
//             icon: Icons.visibility_off_rounded,
//             label: "Private",
//             sub: "Not Sold",
//           ),
//           _Divider(),
//           _QuickInfoItem(
//             icon: Icons.verified_user_rounded,
//             label: "GDPR",
//             sub: "Compliant",
//           ),
//           _Divider(),
//           _QuickInfoItem(
//             icon: Icons.support_agent_rounded,
//             label: "Support",
//             sub: "24/7",
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _QuickInfoItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String sub;
//   const _QuickInfoItem({
//     required this.icon,
//     required this.label,
//     required this.sub,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           width: 36.w,
//           height: 36.w,
//           decoration: BoxDecoration(
//             color: AppColorsNew.gold.withOpacity(0.10),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, size: 16.sp, color: AppColorsNew.gold),
//         ),
//         SizedBox(height: 5.h),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10.sp,
//             fontWeight: FontWeight.w700,
//             color: AppColorsNew.primary,
//           ),
//         ),
//         Text(
//           sub,
//           style: TextStyle(
//             fontSize: 8.5.sp,
//             color: AppColorsNew.textMuted,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class _Divider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 1,
//       height: 40.h,
//       color: AppColorsNew.border,
//     );
//   }
// }
//
// // ═══════════════════════════════════════════════════════════
// // POLICY SECTION CARD
// // ═══════════════════════════════════════════════════════════
// class _PolicySection extends StatefulWidget {
//   final int index;
//   final dynamic section;
//   final bool isLast;
//
//   const _PolicySection({
//     required this.index,
//     required this.section,
//     required this.isLast,
//   });
//
//   @override
//   State<_PolicySection> createState() => _PolicySectionState();
// }
//
// class _PolicySectionState extends State<_PolicySection>
//     with SingleTickerProviderStateMixin {
//   bool _expanded = false;
//   late AnimationController _ctrl;
//   late Animation<double> _rotate;
//   late Animation<double> _fade;
//
//   // Icon per section index
//   static const _icons = [
//     Icons.info_outline_rounded,
//     Icons.tune_rounded,
//     Icons.share_rounded,
//     Icons.security_rounded,
//     Icons.person_outline_rounded,
//     Icons.child_friendly_rounded,
//     Icons.link_rounded,
//     Icons.update_rounded,
//     Icons.contact_mail_rounded,
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _ctrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 280),
//     );
//     _rotate = Tween<double>(begin: 0, end: 0.5).animate(
//       CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
//     );
//     _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
//   }
//
//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }
//
//   void _toggle() {
//     setState(() => _expanded = !_expanded);
//     _expanded ? _ctrl.forward() : _ctrl.reverse();
//   }
//
//   IconData get _sectionIcon {
//     if (widget.index < _icons.length) return _icons[widget.index];
//     return Icons.article_outlined;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 12.h),
//       decoration: BoxDecoration(
//         color: AppColorsNew.surface,
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(
//           color: _expanded
//               ? AppColorsNew.gold.withOpacity(0.4)
//               : AppColorsNew.border,
//           width: _expanded ? 1.5 : 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: _expanded
//                 ? AppColorsNew.gold.withOpacity(0.08)
//                 : Colors.black.withOpacity(0.04),
//             blurRadius: _expanded ? 16 : 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//
//           // ── Header (always visible) ──────────────────
//           GestureDetector(
//             onTap: _toggle,
//             behavior: HitTestBehavior.opaque,
//             child: Padding(
//               padding: EdgeInsets.all(16.w),
//               child: Row(
//                 children: [
//
//                   // Section icon container
//                   Container(
//                     width: 38.w,
//                     height: 38.w,
//                     decoration: BoxDecoration(
//                       gradient: _expanded
//                           ? AppColorsNew.navyGradient
//                           : const LinearGradient(
//                         colors: [
//                           AppColorsNew.surfaceAlt,
//                           AppColorsNew.surfaceAlt,
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(10.r),
//                     ),
//                     child: Icon(
//                       _sectionIcon,
//                       size: 17.sp,
//                       color: _expanded
//                           ? AppColorsNew.gold
//                           : AppColorsNew.textLight,
//                     ),
//                   ),
//
//                   SizedBox(width: 12.w),
//
//                   // Heading text
//                   Expanded(
//                     child: Text(
//                       widget.section.heading,
//                       style: TextStyle(
//                         fontSize: 12.5.sp,
//                         fontWeight: FontWeight.w700,
//                         color: _expanded
//                             ? AppColorsNew.primary
//                             : AppColorsNew.dark,
//                         height: 1.3,
//                       ),
//                     ),
//                   ),
//
//                   SizedBox(width: 8.w),
//
//                   // Animated chevron
//                   RotationTransition(
//                     turns: _rotate,
//                     child: Container(
//                       width: 28.w,
//                       height: 28.w,
//                       decoration: BoxDecoration(
//                         color: _expanded
//                             ? AppColorsNew.gold.withOpacity(0.12)
//                             : AppColorsNew.surfaceAlt,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         Icons.keyboard_arrow_down_rounded,
//                         size: 18.sp,
//                         color: _expanded
//                             ? AppColorsNew.gold
//                             : AppColorsNew.textMuted,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // ── Expandable content ───────────────────────
//           SizeTransition(
//             sizeFactor: _fade,
//             child: FadeTransition(
//               opacity: _fade,
//               child: Column(
//                 children: [
//                   // Gold divider
//                   Container(
//                     margin: EdgeInsets.symmetric(horizontal: 16.w),
//                     height: 1,
//                     decoration: const BoxDecoration(
//                       gradient: AppColorsNew.goldGradient,
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
//                     child: Text(
//                       widget.section.content,
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         height: 1.75,
//                         color: AppColorsNew.textDark,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ═══════════════════════════════════════════════════════════
// // CONTACT CARD
// // ═══════════════════════════════════════════════════════════
// class _ContactCard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 20.w),
//       padding: EdgeInsets.all(20.w),
//       decoration: BoxDecoration(
//         gradient: AppColorsNew.navyGradient,
//         borderRadius: BorderRadius.circular(20.r),
//         boxShadow: [
//           BoxShadow(
//             color: AppColorsNew.primary.withOpacity(0.30),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//
//           // Decorative circle
//           Positioned(
//             right: -20,
//             top: -20,
//             child: Container(
//               width: 100.w,
//               height: 100.w,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white.withOpacity(0.04),
//               ),
//             ),
//           ),
//
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               Row(
//                 children: [
//                   Container(
//                     padding: EdgeInsets.all(8.w),
//                     decoration: BoxDecoration(
//                       color: AppColorsNew.gold.withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(10.r),
//                     ),
//                     child: Icon(
//                       Icons.contact_support_rounded,
//                       color: AppColorsNew.gold,
//                       size: 20.sp,
//                     ),
//                   ),
//                   SizedBox(width: 12.w),
//                   Text(
//                     "Contact Us",
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//
//               SizedBox(height: 16.h),
//
//               // Gold divider
//               Container(
//                 height: 1,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       AppColorsNew.gold.withOpacity(0.6),
//                       Colors.transparent,
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 14.h),
//
//               _ContactRow(
//                 icon: Icons.email_outlined,
//                 label: "Email",
//                 value: "onexhib@gmail.com",
//               ),
//               SizedBox(height: 10.h),
//               _ContactRow(
//                 icon: Icons.business_outlined,
//                 label: "Company",
//                 value: "Sem Group",
//               ),
//               SizedBox(height: 10.h),
//               _ContactRow(
//                 icon: Icons.location_on_outlined,
//                 label: "Address",
//                 value:
//                 "10-A, Link Rd, near partap chowk,\nLudhiana, Punjab 141001",
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _ContactRow extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   const _ContactRow({
//     required this.icon,
//     required this.label,
//     required this.value,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 14.sp, color: AppColorsNew.gold),
//         SizedBox(width: 10.w),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 9.sp,
//                 color: Colors.white.withOpacity(0.50),
//                 letterSpacing: 0.8,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             SizedBox(height: 1.h),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 11.sp,
//                 color: Colors.white.withOpacity(0.90),
//                 height: 1.5,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }
//
// // ═══════════════════════════════════════════════════════════
// // FOOTER
// // ═══════════════════════════════════════════════════════════
// class _Footer extends StatelessWidget {
//   final dynamic policy;
//   const _Footer({required this.policy});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Gold rule
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 40.w),
//           child: Container(
//             height: 1,
//             decoration: const BoxDecoration(
//               gradient: AppColorsNew.goldGradient,
//             ),
//           ),
//         ),
//
//         SizedBox(height: 16.h),
//
//         // Logo
//         Container(
//           width: 40.w,
//           height: 40.w,
//           decoration: BoxDecoration(
//             gradient: AppColorsNew.navyGradient,
//             shape: BoxShape.circle,
//           ),
//           child: Center(
//             child: Image.asset(
//               "assets/images/AppIcon.png",
//               width: 26.w,
//               height: 26.w,
//               fit: BoxFit.contain,
//               errorBuilder: (_, __, ___) => Icon(
//                 Icons.shield_rounded,
//                 color: AppColorsNew.gold,
//                 size: 18.sp,
//               ),
//             ),
//           ),
//         ),
//
//         SizedBox(height: 10.h),
//
//         Text(
//           "ONEXHIB",
//           style: TextStyle(
//             fontSize: 11.sp,
//             fontWeight: FontWeight.w800,
//             color: AppColorsNew.primary,
//             letterSpacing: 3.0,
//           ),
//         ),
//
//         SizedBox(height: 4.h),
//
//         Text(
//           "© 2026 Sem Group. All rights reserved.",
//           style: TextStyle(
//             fontSize: 10.sp,
//             color: AppColorsNew.textMuted,
//           ),
//         ),
//
//         SizedBox(height: 4.h),
//
//         Text(
//           "Last updated: ${policy.effectiveDate}",
//           style: TextStyle(
//             fontSize: 9.sp,
//             color: AppColorsNew.textMuted,
//           ),
//         ),
//       ],
//     );
//   }
// }