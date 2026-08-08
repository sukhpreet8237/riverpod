import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/terms_and_conditions/terms_model.dart';
import 'package:riverpod_sm_practise/features/terms_and_conditions/terms_viewModel.dart';

class TermsScreen extends ConsumerWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final termsAsync = ref.watch(termsProvider);
    final theme = context.appTheme;

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: theme.bg,
      body: termsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        // --- Error -------------------------------------------
        error: (err, _) => Center(
          child: Padding(
            padding:  EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline_outlined,
                color: theme.accentGold, size: 48.sp,
                ),
                SizedBox(height: 16.h),
                Text(
                  'Could not lead Terms & Conditions.\nPlease check your connection.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp, color: theme.textMain
                  ),

                  ),
                   SizedBox(height: 8.h),
                    Text(
                      err.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.sp, color: theme.textMuted
                      ),
                ),
                SizedBox(height: 16.h),
                ElevatedButton.icon(
                  onPressed: () => ref.invalidate(termsProvider),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                )
              ],
            ),
          ),
        ),

        data: (terms) => CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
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
                      )
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 15.sp,
                    )
                  ),
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: _TermsHeroSection(),
              ),
            ),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  _TermsIntroCard(terms:terms),

                  SizedBox(height: 8.h),
                  _TermsQuickInfoStrip(),
                  SizedBox(height: 24),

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
                          "Terms Details",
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
                  ...terms.section.asMap().entries.map((entry) {
                    return _TermsSection(
                      index: entry.key,
                      section: entry.value,
                      isLast: entry.key == terms.section.length - 1,
                    );
                  }),

                  SizedBox(height: 24.h),

                  _TermsContactCard(),
                  SizedBox(height: 40.h),

                  _TermsFooter(terms: terms),

                  SizedBox(height: 30.h),
                ],
              )
            )
          ]
        )
      ),
    );
  }
}

class _TermsHeroSection extends StatelessWidget {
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
              width: 188.w, height: 180.h,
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
              decoration:  BoxDecoration(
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
                    width: 56.w, height: 56.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.10),
                      border: Border.all(
                        color: theme.accentGold.withOpacity(0.5),
                        width: 1.5,
                      )
                    ),

                    child: Icon(
                      Icons.gavel_rounded,
                      color: theme.accentGold,
                      size: 26.sp,
                    ),
                  ),
                  SizedBox(height: 16.h),

                  Text(
                    "Terms &",
                    style: TextStyle(
                      fontSize: 32.sp, fontWeight: FontWeight.w800,
                      color: Colors.white, height: 1.1, letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    "Conditions",
                    style: TextStyle(
                      fontSize: 32.sp, fontWeight: FontWeight.w800,
                      color: theme.accentGold, height: 1.1, letterSpacing: -0.5,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Container(
                    width: 48.w, height: 2,
                    decoration: BoxDecoration(
                      gradient: theme.goldGradient
                    ),
                  ),
                  SizedBox(height: 10.h),

                  Text(
                    "Onexhib -- Please read before using the app.",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.white.withOpacity(0.60),
                      letterSpacing: 0.2,
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}

class _TermsIntroCard extends StatelessWidget {
  final TermsModel terms;
  const _TermsIntroCard({required this.terms});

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
        ]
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
                  child: Image.asset("assets/images/AppIcon.png",
                  width: 28.w, height: 28.w, fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.gavel_rounded,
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
                      terms.subTitle.isNotEmpty ? terms.subTitle :terms.title,
                      style: TextStyle(
                        fontSize: 14.sp, fontWeight: FontWeight.w700,
                        color:  theme.primaryAccent,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_rounded,
                        size: 10.sp, color: theme.accentGold,
                        ),
                        SizedBox(width: 4.w),
                        Text("Effective: ${terms.effectiveDate}",
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: theme.textSecondary
                        ),
                        )
                      ],
                    ),
                    SizedBox(height: 16.h),

                    Container(
                      height: 1,
                      decoration: BoxDecoration(
                        gradient: theme.goldGradient
                      ),
                    ),
                    SizedBox(height: 14.h,),

                    Text(
                      "These Terms and Conditions govern the use of the Onexhib "
                       "mobile application. By accessing or using the app, you agree "
                       "to comply with these terms. If you do not agree, please do not use the app.",
                      style: TextStyle(
                        fontSize: 12.sp, height: 1.7,
                        color: theme.textMain,
                      ),
                    )
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class _TermsQuickInfoStrip extends StatelessWidget {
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
          _TermsQuickItem(
              icon: Icons.balance_rounded,
              label: "Legal",
              sub: "Binding"),
          _TermsStripDivider(),
          _TermsQuickItem(
              icon: Icons.how_to_reg_rounded,
              label: "Fair",
              sub: "Usage"),
          _TermsStripDivider(),
          _TermsQuickItem(
              icon: Icons.gavel_rounded,
              label: "India",
              sub: "Law"),
          _TermsStripDivider(),
          _TermsQuickItem(
              icon: Icons.support_agent_rounded,
              label: "Support",
              sub: "24/7"),
        ],
      ),
    );
  }
}

class _TermsQuickItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  const _TermsQuickItem (
  {required this.icon, required this.label, required this.sub});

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
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: theme.primaryAccent)),
        Text(sub,
            style: TextStyle(
                fontSize: 8.5.sp, color: theme.textMuted)),
      ],
    );
  }
}

class _TermsStripDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 40.h, color: context.appTheme.border);
}

// ═══════════════════════════════════════════════════════════
// TERMS SECTION CARD  (expandable, same animation as Privacy)
// ═══════════════════════════════════════════════════════════
class _TermsSection extends StatefulWidget {
  final int index;
  final TermsSection section;
  final bool isLast;

  const _TermsSection({
    required this.index,
    required this.section,
    required this.isLast,
  });

  @override
  State<_TermsSection> createState() => _TermsSectionState();
}

class _TermsSectionState extends State<_TermsSection>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late AnimationController _ctrl;
  late Animation<double> _rotate;
  late Animation<double> _fade;

  // One icon per section — matches 10 T&C sections
  static const _icons = [
    Icons.apps_rounded,               // 1. Use of the App
    Icons.manage_accounts_rounded,    // 2. User Accounts
    Icons.event_rounded,              // 3. Exhibition Information
    Icons.app_registration_rounded,   // 4. Exhibition Registration
    Icons.copyright_rounded,          // 5. Intellectual Property
    Icons.remove_moderator_rounded,   // 6. Limitation of Liability
    Icons.block_rounded,              // 7. Termination of Access
    Icons.edit_note_rounded,          // 8. Changes to Terms
    Icons.account_balance_rounded,    // 9. Governing Law
    Icons.contact_mail_rounded,       // 10. Contact Information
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
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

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
          color: _expanded
              ? theme.accentGold.withOpacity(0.4)
              : theme.border,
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

          // ── Header (always visible) ────────────────────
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
                        theme.surfaceAlt,
                      ]),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      _sectionIcon, size: 17.sp,
                      color: _expanded
                          ? theme.accentGold
                          : theme.textSecondary,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      widget.section.heading,
                      style: TextStyle(
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w700,
                        color: _expanded
                            ? theme.primaryAccent
                            : theme.textMain,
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
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 18.sp,
                        color: _expanded
                            ? theme.accentGold
                            : theme.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Expandable content ─────────────────────────
          SizeTransition(
            sizeFactor: _fade,
            child: FadeTransition(
              opacity: _fade,
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    height: 1,
                    decoration: BoxDecoration(
                        gradient: theme.goldGradient),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
                    child: Text(
                      widget.section.content,
                      style: TextStyle(
                        fontSize: 12.sp, height: 1.75,
                        color: theme.textMain,
                      ),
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
// CONTACT CARD
// ═══════════════════════════════════════════════════════════
class _TermsContactCard extends StatelessWidget {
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
              _TermsContactRow(
                  icon: Icons.email_outlined,
                  label: "Email",
                  value: "onexhib@gmail.com"),
              SizedBox(height: 10.h),
              _TermsContactRow(
                  icon: Icons.business_outlined,
                  label: "Company",
                  value: "Sem Group"),
              SizedBox(height: 10.h),
              _TermsContactRow(
                icon: Icons.location_on_outlined,
                label: "Address",
                value:
                "10-A, Link Rd, near partap chowk,\nLudhiana, Punjab 141001",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TermsContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _TermsContactRow(
      {required this.icon, required this.label, required this.value});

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
                    fontSize: 9.sp,
                    color: Colors.white.withOpacity(0.50),
                    letterSpacing: 0.8,
                    fontWeight: FontWeight.w600)),
            SizedBox(height: 1.h),
            Text(value,
                style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.white.withOpacity(0.90),
                    height: 1.5)),
          ],
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════
// FOOTER
// ═══════════════════════════════════════════════════════════
class _TermsFooter extends StatelessWidget {
  final TermsModel terms;
  const _TermsFooter({required this.terms});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
                gradient: theme.goldGradient),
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
                Icons.gavel_rounded,
                color: theme.accentGold, size: 18.sp,
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          "ONEXHIB",
          style: TextStyle(
              fontSize: 11.sp, fontWeight: FontWeight.w800,
              color: theme.primaryAccent, letterSpacing: 3.0),
        ),
        SizedBox(height: 4.h),
        Text(
          "© 2026 Sem Group. All rights reserved.",
          style: TextStyle(fontSize: 10.sp, color: theme.textMuted),
        ),
        SizedBox(height: 4.h),
        Text(
          "Last updated: ${terms.effectiveDate}",
          style: TextStyle(fontSize: 9.sp, color: theme.textMuted),
        ),
      ],
    );
  }
}
