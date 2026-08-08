// ============================================================
//  profile_qr_screen.dart
//  Path: lib/features/auth/presentation/profile_qr_screen.dart
//
//  ✅ QR code displayed prominently at top (read-only, from login)
//  ✅ Profile completion bar (empty fields shown in red)
//  ✅ All fields pre-filled from login state
//  ✅ On save: calls PUT API → updates LoginState → QR refreshes
//  ✅ User cannot edit QR — it's server-generated
// ============================================================

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/profile_qr/update_qr_profilevm.dart';

class ProfileQRScreen extends ConsumerStatefulWidget {
  const ProfileQRScreen({super.key});

  @override
  ConsumerState<ProfileQRScreen> createState() => _ProfileQRScreenState();
}

class _ProfileQRScreenState extends ConsumerState<ProfileQRScreen> {
  // ── Controllers — pre-filled in initState ─────────────────
  late final TextEditingController _nameCtrl;
  late final TextEditingController _mobileCtrl;
  late final TextEditingController _countryCtrl;
  late final TextEditingController _stateCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _pincodeCtrl;
  late final TextEditingController _designationCtrl;
  late final TextEditingController _companyCtrl;
  late final TextEditingController _websiteCtrl;
  late final TextEditingController _industryCtrl;
  late final TextEditingController _productsCtrl;
  late final TextEditingController _howKnowCtrl;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:          Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    _initControllers();
  }

  void _initControllers() {
    final u = ref.read(loginViewModelProvider).user;
    _nameCtrl        = TextEditingController(text: u?.name        ?? '');
    _mobileCtrl      = TextEditingController(text: u?.mobile      ?? '');
    _countryCtrl     = TextEditingController(text: u?.country     ?? '');
    _stateCtrl       = TextEditingController(text: u?.state       ?? '');
    _cityCtrl        = TextEditingController(text: u?.city        ?? '');
    _addressCtrl     = TextEditingController(text: u?.address     ?? '');
    _pincodeCtrl     = TextEditingController(text: u?.pincode     ?? '');
    _designationCtrl = TextEditingController(text: u?.designation ?? '');
    _companyCtrl     = TextEditingController(text: u?.companyName ?? '');
    _websiteCtrl     = TextEditingController(text: u?.website     ?? '');
    _industryCtrl    = TextEditingController(text: u?.yourIndustry        ?? '');
    _productsCtrl    = TextEditingController(text: u?.productsLookingFor  ?? '');
    _howKnowCtrl     = TextEditingController(text: u?.howDoKnowAboutUs    ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();        _mobileCtrl.dispose();
    _countryCtrl.dispose();     _stateCtrl.dispose();
    _cityCtrl.dispose();        _addressCtrl.dispose();
    _pincodeCtrl.dispose();     _designationCtrl.dispose();
    _companyCtrl.dispose();     _websiteCtrl.dispose();
    _industryCtrl.dispose();    _productsCtrl.dispose();
    _howKnowCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final vm = ref.read(updateProfileViewModelProvider.notifier);
    final success = await vm.updateProfile(
      name:               _nameCtrl.text.trim(),
      mobileNumber:       _mobileCtrl.text.trim(),
      country:            _countryCtrl.text.trim(),
      stateName:              _stateCtrl.text.trim(),
      city:               _cityCtrl.text.trim(),
      designation:        _designationCtrl.text.trim(),
      companyName:        _companyCtrl.text.trim(),
      address:            _addressCtrl.text.trim(),
      pincode:            _pincodeCtrl.text.trim(),
      website:            _websiteCtrl.text.trim(),
      yourIndustry:       _industryCtrl.text.trim(),
      productsLookingFor: _productsCtrl.text.trim(),
      howDoKnowAboutUs:   _howKnowCtrl.text.trim(),
    );

    if (!mounted) return;
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Profile updated successfully ✓'),
        backgroundColor: context.appTheme.primaryLight,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      ));
    } else {
      final err = ref.read(updateProfileViewModelProvider).error ?? 'Update failed.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(err),
        backgroundColor: const Color(0xFFD94F4F),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch login state — QR and completion auto-update after save
    final user       = ref.watch(loginViewModelProvider).user;
    final vmState    = ref.watch(updateProfileViewModelProvider);
    final theme      = context.appTheme;

    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [

          // ── APP BAR ─────────────────────────────────────
          SliverAppBar(
            expandedHeight:  130.h,
            pinned:          true,
            backgroundColor: theme.primary,
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: EdgeInsets.all(8.w),
              child: GestureDetector(
                onTap: () {
                  SystemChrome.setSystemUIOverlayStyle(
                    const SystemUiOverlayStyle(
                        statusBarIconBrightness: Brightness.light),
                  );
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color:  Colors.white.withOpacity(0.12),
                    shape:  BoxShape.circle,
                    border: Border.all(
                        color: Colors.white.withOpacity(0.25), width: 1),
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 15.sp),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                    gradient: theme.navyGradient),
                child: Stack(
                  children: [
                    Positioned(
                      top: -30.h, right: -20.w,
                      child: Container(
                        width: 140.w, height: 140.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            theme.accentGold.withOpacity(0.2),
                            Colors.transparent,
                          ]),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Logo pill
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 9.w, vertical: 3.h),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: theme.accentGold
                                              .withOpacity(0.5)),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.layers_outlined,
                                            color: theme.accentGold, size: 9.sp),
                                        SizedBox(width: 4.w),
                                        Text('ONEXHIB',
                                            style: TextStyle(
                                              color:        theme.accentGold,
                                              fontSize:     8.sp,
                                              fontWeight:   FontWeight.w700,
                                              letterSpacing: 1.8,
                                            )),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 7.h),
                                  Text('My Profile',
                                      style: TextStyle(
                                        fontSize:   21.sp,
                                        fontWeight: FontWeight.w700,
                                        color:      Colors.white,
                                      )),
                                  SizedBox(height: 5.h),
                                  Container(
                                    width: 34.w, height: 2.h,
                                    decoration: BoxDecoration(
                                      gradient:     theme.goldGradient,
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              // Completion badge
                              if (user != null)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.w, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    color: user.isProfileComplete
                                        ? theme.accentGold
                                        : const Color(0xFFD94F4F),
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Text(
                                    user.isProfileComplete
                                        ? 'Complete ✓'
                                        : '${(user.completionRatio * 100).toInt()}% Done',
                                    style: TextStyle(
                                      fontSize:   10.sp,
                                      fontWeight: FontWeight.w800,
                                      color:      user.isProfileComplete
                                          ? theme.primary
                                          : Colors.white,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 40.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── QR CODE CARD ───────────────────────
                  _BigQRSection(user: user),

                  // ── COMPLETION BAR ─────────────────────
                  if (user != null) ...[
                    SizedBox(height: 20.h),
                    _CompletionBar(user: user),
                  ],

                  SizedBox(height: 24.h),

                  // ── FORM ───────────────────────────────
                  _SectionLabel(label: 'Personal Info'),
                  SizedBox(height: 12.h),
                  _FormCard(children: [
                    _ProfileField(ctrl: _nameCtrl,   label: 'Full Name',    icon: Icons.person_outline_rounded,    required: true),
                    _FormDivider(),
                    _ProfileField(ctrl: _mobileCtrl, label: 'Mobile Number', icon: Icons.phone_outlined,            required: true, keyboard: TextInputType.phone),
                  ]),

                  SizedBox(height: 20.h),
                  _SectionLabel(label: 'Professional Info'),
                  SizedBox(height: 12.h),
                  _FormCard(children: [
                    _ProfileField(ctrl: _designationCtrl, label: 'Designation',   icon: Icons.badge_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _companyCtrl,     label: 'Company Name',  icon: Icons.business_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _websiteCtrl,     label: 'Website',       icon: Icons.language_outlined,     keyboard: TextInputType.url),
                    _FormDivider(),
                    _ProfileField(ctrl: _industryCtrl,    label: 'Your Industry', icon: Icons.category_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _productsCtrl,    label: 'Products Looking For', icon: Icons.search_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _howKnowCtrl,     label: 'How did you know about us?', icon: Icons.info_outline_rounded),
                  ]),

                  SizedBox(height: 20.h),
                  _SectionLabel(label: 'Location'),
                  SizedBox(height: 12.h),
                  _FormCard(children: [
                    _ProfileField(ctrl: _countryCtrl, label: 'Country', icon: Icons.public_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _stateCtrl,   label: 'State',   icon: Icons.map_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _cityCtrl,    label: 'City',    icon: Icons.location_city_outlined),
                    _FormDivider(),
                    _ProfileField(ctrl: _addressCtrl, label: 'Address', icon: Icons.home_outlined, maxLines: 2),
                    _FormDivider(),
                    _ProfileField(ctrl: _pincodeCtrl, label: 'Pincode', icon: Icons.pin_outlined, keyboard: TextInputType.number),
                  ]),

                  SizedBox(height: 32.h),

                  // ── SAVE BUTTON ────────────────────────
                  _SaveButton(
                    isLoading: vmState.isLoading,
                    onPressed: _save,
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

// ──────────────────────────────────────────────────────────
// QR CODE CARD
// ──────────────────────────────────────────────────────────
class _BigQRSection extends StatelessWidget {
  final UserModel? user;
  const _BigQRSection({required this.user});

  @override
  Widget build(BuildContext context) {
    final qr = user?.qrCode;
    final hasQr = qr != null && qr.isNotEmpty;
    final theme = context.appTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [

          // Title
          Text(
            "My QR Code",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: theme.primaryAccent,
            ),
          ),

          SizedBox(height: 16.h),

          // QR BOX (BIG)
          Container(
            width: 300.w,
            height: 300.w,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: theme.primary.withOpacity(0.2),
                width: 2,
              ),
            ),
            child: hasQr
                ? ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Builder(
                builder: (context) {
                  try {
                    final bytes = _decodeQr(qr!);

                    if (bytes.isEmpty) {
                      return const Center(
                        child: Icon(Icons.broken_image, color: Colors.red),
                      );
                    }

                    return Image.memory(
                      bytes,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                      errorBuilder: (_, __, ___) {
                        return const Center(
                          child: Icon(Icons.error, color: Colors.red),
                        );
                      },
                    );
                  } catch (e) {
                    return const Center(
                      child: Icon(Icons.error_outline, color: Colors.red),
                    );
                  }
                },
              ),
            )
                : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.qr_code_2_rounded,
                    size: 60.sp, color: theme.border),
                SizedBox(height: 8.h),
                Text(
                  "No QR Available",
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: theme.textMuted,
                  ),
                )
              ],
            ),
          ),

          SizedBox(height: 14.h),

          // User name below QR
          // Text(
          //   user?.name ?? "User Name",
          //   style: TextStyle(
          //     fontSize: 14.sp,
          //     fontWeight: FontWeight.w600,
          //     color: AppColorsNew.dark,
          //   ),
          // ),
          //
          // SizedBox(height: 4.h),
          //
          // Text(
          //   user?.email ?? "",
          //   style: TextStyle(
          //     fontSize: 11.sp,
          //     color: AppColorsNew.textMuted,
          //   ),
          // ),

          SizedBox(height: 10.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, size: 12.sp, color: Colors.grey),
              SizedBox(width: 4.w),
              Text(
                "Auto-generated QR",
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.grey,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Uint8List _decodeQr(String base64Str) {
    try {
      final cleaned = base64Str.contains(',')
          ? base64Str.split(',').last
          : base64Str;

      return base64Decode(cleaned);
    } catch (e) {
      return Uint8List(0);
    }
  }
}

// ──────────────────────────────────────────────────────────
// COMPLETION BAR
// ──────────────────────────────────────────────────────────
class _CompletionBar extends StatelessWidget {
  final UserModel user;
  const _CompletionBar({required this.user});

  @override
  Widget build(BuildContext context) {
    final theme   = context.appTheme;
    final pct     = user.completionRatio;
    final isComplete = user.isProfileComplete;
    final color   = isComplete
        ? theme.accentGold
        : pct > 0.6
        ? theme.primaryAccent
        : const Color(0xFFD94F4F);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color:        theme.surface,
        borderRadius: BorderRadius.circular(14.r),
        border:       Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isComplete
                    ? Icons.check_circle_outline_rounded
                    : Icons.warning_amber_rounded,
                color: color,
                size:  16.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  isComplete
                      ? 'Profile is complete!'
                      : 'Profile is incomplete — fill in the missing fields below',
                  style: TextStyle(
                    fontSize:   12.sp,
                    fontWeight: FontWeight.w600,
                    color:      isComplete ? theme.textMain : color,
                  ),
                ),
              ),
              Text(
                '${(pct * 100).toInt()}%',
                style: TextStyle(
                  fontSize:   13.sp,
                  fontWeight: FontWeight.w800,
                  color:      color,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: LinearProgressIndicator(
              value:           pct,
              minHeight:       7.h,
              backgroundColor: theme.surfaceAlt,
              valueColor:      AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SECTION LABEL
// ──────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Row(
      children: [
        Container(
          width: 3.w, height: 16.h,
          decoration: BoxDecoration(
            gradient:     theme.goldGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize:    11.sp,
            fontWeight:  FontWeight.w800,
            color:       theme.primaryAccent,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────
// FORM CARD
// ──────────────────────────────────────────────────────────
class _FormCard extends StatelessWidget {
  final List<Widget> children;
  const _FormCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      decoration: BoxDecoration(
        color:        theme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border:       Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color:      theme.primary.withOpacity(0.04),
            blurRadius: 12,
            offset:     const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _FormDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Divider(height: 1, color: context.appTheme.border, indent: 52.w);
}

// ──────────────────────────────────────────────────────────
// PROFILE FIELD — shows red asterisk if required & empty
// ──────────────────────────────────────────────────────────
class _ProfileField extends StatefulWidget {
  final TextEditingController ctrl;
  final String                label;
  final IconData              icon;
  final bool                  required;
  final TextInputType?        keyboard;
  final int                   maxLines;

  const _ProfileField({
    required this.ctrl,
    required this.label,
    required this.icon,
    this.required  = false,
    this.keyboard,
    this.maxLines  = 1,
  });

  @override
  State<_ProfileField> createState() => _ProfileFieldState();
}

class _ProfileFieldState extends State<_ProfileField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isEmpty = widget.ctrl.text.trim().isEmpty;
    final showWarning = widget.required && isEmpty;
    final theme = context.appTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width:  36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: showWarning
                  ? const Color(0xFFFFEEEE)
                  : _focused
                  ? theme.primary.withOpacity(0.1)
                  : theme.surfaceAlt,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              widget.icon,
              color: showWarning
                  ? const Color(0xFFD94F4F)
                  : _focused
                  ? theme.primaryAccent
                  : theme.textMuted,
              size: 17.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Focus(
              onFocusChange: (f) => setState(() => _focused = f),
              child: TextField(
                controller:   widget.ctrl,
                keyboardType: widget.keyboard,
                maxLines:     widget.maxLines,
                style: TextStyle(
                  fontSize:   13.sp,
                  color:      theme.textMain,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  labelText: widget.required
                      ? '${widget.label} *'
                      : widget.label,
                  labelStyle: TextStyle(
                    fontSize:  11.sp,
                    color:     showWarning
                        ? const Color(0xFFD94F4F)
                        : theme.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                  border:         InputBorder.none,
                  isDense:        true,
                  contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SAVE BUTTON
// ──────────────────────────────────────────────────────────
class _SaveButton extends StatelessWidget {
  final bool         isLoading;
  final VoidCallback onPressed;
  const _SaveButton({required this.isLoading, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width:  double.infinity,
        height: 54.h,
        decoration: BoxDecoration(
          gradient: isLoading
              ? LinearGradient(colors: [
            theme.primary.withOpacity(0.5),
            theme.primaryLight.withOpacity(0.5),
          ])
              : LinearGradient(colors: [
            theme.primary,
            theme.primaryLight,
          ]),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: isLoading
              ? []
              : [
            BoxShadow(
              color:      theme.primary.withOpacity(0.35),
              blurRadius: 14,
              offset:     const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
            width: 22.w, height: 22.w,
            child: const CircularProgressIndicator(
                strokeWidth: 2, color: Colors.white),
          )
              : ShaderMask(
            shaderCallback: (b) => LinearGradient(
              colors: [theme.accentGold, theme.accentGoldLight],
            ).createShader(b),
            child: Text(
              'Save Profile',
              style: TextStyle(
                fontSize:    15.sp,
                fontWeight:  FontWeight.w700,
                color:       Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}