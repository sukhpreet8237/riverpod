// ============================================================
//  contact_support_screen.dart
//  Path: lib/features/support/views/contact_support_screen.dart
//
//  ✅ Form: name, email, message — pre-filled from login state
//  ✅ Calls POST /app/support on submit
//  ✅ Success state shows ticket ID with elegant animation
//  ✅ Uses only AppColorsNew palette
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/contact_support/support_viewmodel.dart';

class ContactSupportScreen extends ConsumerStatefulWidget {
  const ContactSupportScreen({super.key});

  @override
  ConsumerState<ContactSupportScreen> createState() =>
      _ContactSupportScreenState();
}

class _ContactSupportScreenState
    extends ConsumerState<ContactSupportScreen>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _messageCtrl;

  String? _nameError;
  String? _emailError;
  String? _messageError;

  late AnimationController _successCtrl;
  late Animation<double>   _successScale;
  late Animation<double>   _successFade;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:          Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    // Pre-fill name & email from login state
    final user   = ref.read(loginViewModelProvider).user;
    _nameCtrl    = TextEditingController(text: user?.name  ?? '');
    _emailCtrl   = TextEditingController(text: user?.email ?? '');
    _messageCtrl = TextEditingController();

    _successCtrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 600),
    );
    _successScale = CurvedAnimation(
        parent: _successCtrl, curve: Curves.elasticOut);
    _successFade = CurvedAnimation(
        parent: _successCtrl, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    _successCtrl.dispose();
    super.dispose();
  }

  // ── Validation ────────────────────────────────────────────
  bool _validate() {
    setState(() {
      _nameError = _nameCtrl.text.trim().isEmpty
          ? 'Name is required'
          : null;

      final email = _emailCtrl.text.trim();
      if (email.isEmpty) {
        _emailError = 'Email is required';
      } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
          .hasMatch(email)) {
        _emailError = 'Invalid email format';
      } else {
        _emailError = null;
      }

      _messageError = _messageCtrl.text.trim().length < 10
          ? 'Message must be at least 10 characters'
          : null;
    });
    return _nameError == null && _emailError == null && _messageError == null;
  }

  // ── Submit ────────────────────────────────────────────────
  Future<void> _submit() async {
    if (!_validate()) return;

    final success = await ref
        .read(supportViewModelProvider.notifier)
        .submitSupport(
      name:    _nameCtrl.text.trim(),
      email:   _emailCtrl.text.trim(),
      message: _messageCtrl.text.trim(),
    );

    if (success) {
      _successCtrl.forward();
    } else if (mounted) {
      final error = ref.read(supportViewModelProvider).error ?? 'Submission failed.';
      AppToast.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vmState = ref.watch(supportViewModelProvider);
    final theme = context.appTheme;

    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [

          // ── APP BAR ─────────────────────────────────────
          SliverAppBar(
            expandedHeight:  140.h,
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
                    // Gold glow top-right
                    Positioned(
                      top: -30.h, right: -20.w,
                      child: Container(
                        width: 160.w, height: 160.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            theme.accentGold.withOpacity(0.18),
                            Colors.transparent,
                          ]),
                        ),
                      ),
                    ),
                    // Gold glow bottom-left
                    Positioned(
                      bottom: -20.h, left: -20.w,
                      child: Container(
                        width: 100.w, height: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [
                            theme.accentGoldLight.withOpacity(0.1),
                            Colors.transparent,
                          ]),
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 18.h),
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
                                      borderRadius:
                                      BorderRadius.circular(20.r),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.layers_outlined,
                                            color: theme.accentGold,
                                            size:  9.sp),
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
                                  Text('Contact Support',
                                      style: TextStyle(
                                        fontSize:   21.sp,
                                        fontWeight: FontWeight.w700,
                                        color:      Colors.white,
                                      )),
                                  SizedBox(height: 5.h),
                                  Container(
                                    width: 40.w, height: 2.h,
                                    decoration: BoxDecoration(
                                      gradient: theme.goldGradient,
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              // Support icon badge
                              Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.10),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: theme.accentGold.withOpacity(0.3),
                                      width: 1),
                                ),
                                child: Icon(Icons.support_agent_rounded,
                                    color: theme.accentGoldLight,
                                    size:  24.sp),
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

          // ── BODY ─────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 40.h),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve:  Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: vmState.isSuccess
                    ? _SuccessCard(
                  key:      const ValueKey('success'),
                  ticketId: vmState.ticketId,
                  scaleAnim: _successScale,
                  fadeAnim:  _successFade,
                  onDone:    () => Navigator.pop(context),
                )
                    : _FormBody(
                  key:          const ValueKey('form'),
                  nameCtrl:     _nameCtrl,
                  emailCtrl:    _emailCtrl,
                  messageCtrl:  _messageCtrl,
                  nameError:    _nameError,
                  emailError:   _emailError,
                  messageError: _messageError,
                  isLoading:    vmState.isLoading,
                  apiError:     vmState.error,
                  onSubmit:     _submit,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// FORM BODY
// ──────────────────────────────────────────────────────────
class _FormBody extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController messageCtrl;
  final String?    nameError;
  final String?    emailError;
  final String?    messageError;
  final bool       isLoading;
  final String?    apiError;
  final VoidCallback onSubmit;

  const _FormBody({
    super.key,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.messageCtrl,
    required this.nameError,
    required this.emailError,
    required this.messageError,
    required this.isLoading,
    required this.apiError,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ── Info banner ──────────────────────────────────
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              theme.accentGold.withOpacity(0.10),
              theme.accentGoldLight.withOpacity(0.05),
            ]),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
                color: theme.accentGold.withOpacity(0.25), width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color:        theme.accentGold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(Icons.info_outline_rounded,
                    color: theme.accentGold, size: 18.sp),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'We\'re here to help',
                      style: TextStyle(
                        fontSize:   13.sp,
                        fontWeight: FontWeight.w700,
                        color:      theme.textMain,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'Fill in the form below and our team will get back to you via email.',
                      style: TextStyle(
                          fontSize: 11.sp,
                          color:    theme.textSecondary,
                          height:   1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 24.h),

        // ── Form card ────────────────────────────────────
        Container(
          decoration: BoxDecoration(
            color:        theme.surface,
            borderRadius: BorderRadius.circular(20.r),
            border:       Border.all(color: theme.border),
            boxShadow: [
              BoxShadow(
                color:      theme.primary.withOpacity(0.05),
                blurRadius: 16,
                offset:     const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [

              // Name
              _SupportField(
                controller: nameCtrl,
                label:      'Full Name',
                hint:       'Enter your full name',
                icon:       Icons.person_outline_rounded,
                errorText:  nameError,
                isFirst:    true,
              ),

              Divider(height: 1, color: theme.border, indent: 56.w),

              // Email
              _SupportField(
                controller:  emailCtrl,
                label:       'Email Address',
                hint:        'name@example.com',
                icon:        Icons.email_outlined,
                errorText:   emailError,
                keyboard:    TextInputType.emailAddress,
              ),

              Divider(height: 1, color: theme.border, indent: 56.w),

              // Message
              _SupportField(
                controller: messageCtrl,
                label:      'Message',
                hint:       'Describe your issue or question in detail...',
                icon:       Icons.chat_bubble_outline_rounded,
                errorText:  messageError,
                maxLines:   5,
                isLast:     true,
              ),
            ],
          ),
        ),

        // ── API error ────────────────────────────────────
        if (apiError != null) ...[
          SizedBox(height: 12.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            decoration: BoxDecoration(
              color:        const Color(0xFFFFEEEE),
              borderRadius: BorderRadius.circular(10.r),
              border:       Border.all(color: const Color(0xFFFFCCCC)),
            ),
            child: Row(
              children: [
                Icon(Icons.error_outline_rounded,
                    color: const Color(0xFFD94F4F), size: 16.sp),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(apiError!,
                      style: TextStyle(
                          fontSize: 12.sp,
                          color:    const Color(0xFFD94F4F))),
                ),
              ],
            ),
          ),
        ],

        SizedBox(height: 32.h),

        // ── Submit button ────────────────────────────────
        _SubmitButton(isLoading: isLoading, onPressed: onSubmit),

        SizedBox(height: 20.h),

        // ── Response time note ───────────────────────────
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.schedule_rounded,
                  color: theme.textMuted, size: 13.sp),
              SizedBox(width: 5.w),
              Text(
                'Typical response time: 24–48 hours',
                style: TextStyle(
                    fontSize: 11.sp, color: theme.textMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────
// SUPPORT FIELD
// ──────────────────────────────────────────────────────────
class _SupportField extends StatefulWidget {
  final TextEditingController controller;
  final String       label;
  final String       hint;
  final IconData     icon;
  final String?      errorText;
  final TextInputType? keyboard;
  final int          maxLines;
  final bool         isFirst;
  final bool         isLast;

  const _SupportField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.errorText,
    this.keyboard,
    this.maxLines = 1,
    this.isFirst  = false,
    this.isLast   = false,
  });

  @override
  State<_SupportField> createState() => _SupportFieldState();
}

class _SupportFieldState extends State<_SupportField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;
    final theme = context.appTheme;

    return Container(
      decoration: BoxDecoration(
        color: _focused
            ? theme.primary.withOpacity(0.02)
            : Colors.transparent,
        borderRadius: BorderRadius.vertical(
          top:    widget.isFirst ? Radius.circular(20.r) : Radius.zero,
          bottom: widget.isLast  ? Radius.circular(20.r) : Radius.zero,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Icon box
          Padding(
            padding: EdgeInsets.only(top: 14.h),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width:  36.w,
              height: 36.w,
              decoration: BoxDecoration(
                color: hasError
                    ? const Color(0xFFFFEEEE)
                    : _focused
                    ? theme.primary.withOpacity(0.10)
                    : theme.surfaceAlt,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                widget.icon,
                color: hasError
                    ? const Color(0xFFD94F4F)
                    : _focused
                    ? theme.primaryAccent
                    : theme.textMuted,
                size: 17.sp,
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // TextField
          Expanded(
            child: Focus(
              onFocusChange: (f) => setState(() => _focused = f),
              child: TextField(
                controller:   widget.controller,
                keyboardType: widget.keyboard,
                maxLines:     widget.maxLines,
                style: TextStyle(
                  fontSize:   13.sp,
                  color:      theme.textMain,
                  fontWeight: FontWeight.w500,
                  height:     1.5,
                ),
                decoration: InputDecoration(
                  labelText:  widget.label,
                  hintText:   widget.hint,
                  errorText:  widget.errorText,
                  labelStyle: TextStyle(
                    fontSize:   11.sp,
                    color:      hasError
                        ? const Color(0xFFD94F4F)
                        : _focused
                        ? theme.primaryAccent
                        : theme.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                  hintStyle: TextStyle(
                      color:    theme.textMuted,
                      fontSize: 12.sp),
                  errorStyle: TextStyle(
                      fontSize: 10.sp,
                      color:    const Color(0xFFD94F4F)),
                  border:          InputBorder.none,
                  isDense:         true,
                  contentPadding:  EdgeInsets.symmetric(vertical: 12.h),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────
// SUBMIT BUTTON
// ──────────────────────────────────────────────────────────
class _SubmitButton extends StatelessWidget {
  final bool         isLoading;
  final VoidCallback onPressed;
  const _SubmitButton({required this.isLoading, required this.onPressed});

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
            : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShaderMask(
              shaderCallback: (b) => LinearGradient(
                colors: [theme.accentGold, theme.accentGoldLight],
              ).createShader(b),
              child: Icon(Icons.send_rounded,
                  color: Colors.white, size: 18.sp),
            ),
            SizedBox(width: 10.w),
            ShaderMask(
              shaderCallback: (b) => LinearGradient(
                colors: [theme.accentGold, theme.accentGoldLight],
              ).createShader(b),
              child: Text(
                'Send Message',
                style: TextStyle(
                  fontSize:    15.sp,
                  fontWeight:  FontWeight.w700,
                  color:       Colors.white,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  }
}

// ──────────────────────────────────────────────────────────
// SUCCESS CARD
// ──────────────────────────────────────────────────────────
class _SuccessCard extends StatelessWidget {
  final String?    ticketId;
  final Animation<double> scaleAnim;
  final Animation<double> fadeAnim;
  final VoidCallback onDone;

  const _SuccessCard({
    super.key,
    required this.ticketId,
    required this.scaleAnim,
    required this.fadeAnim,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return FadeTransition(
      opacity: fadeAnim,
      child: ScaleTransition(
        scale: scaleAnim,
        child: Column(
          children: [
            SizedBox(height: 20.h),

            // Success illustration
            Container(
              width:  120.w,
              height: 120.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [theme.primary, theme.primaryLight],
                  begin:  Alignment.topLeft,
                  end:    Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color:      theme.primary.withOpacity(0.3),
                    blurRadius: 24,
                    offset:     const Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Decorative ring
                  Container(
                    width:  100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: theme.accentGold.withOpacity(0.3),
                          width: 1),
                    ),
                  ),
                  Icon(Icons.check_circle_outline_rounded,
                      color: theme.accentGoldLight, size: 52.sp),
                ],
              ),
            ),

            SizedBox(height: 28.h),

            Text(
              'Message Sent!',
              style: TextStyle(
                fontSize:   22.sp,
                fontWeight: FontWeight.w800,
                color:      theme.textMain,
              ),
            ),

            SizedBox(height: 10.h),

            Text(
              'Your support request has been submitted.\nWe\'ll reach out to your email shortly.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.sp,
                color:    theme.textSecondary,
                height:   1.55,
              ),
            ),

            // Ticket ID
            if (ticketId != null) ...[
              SizedBox(height: 24.h),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: 20.w, vertical: 14.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    theme.accentGold.withOpacity(0.12),
                    theme.accentGoldLight.withOpacity(0.06),
                  ]),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                      color: theme.accentGold.withOpacity(0.3), width: 1),
                ),
                child: Column(
                  children: [
                    Text(
                      'Ticket Reference',
                      style: TextStyle(
                        fontSize:    10.sp,
                        fontWeight:  FontWeight.w700,
                        color:       theme.textMuted,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      '#${ticketId!.substring(0, 8).toUpperCase()}',
                      style: TextStyle(
                        fontSize:    18.sp,
                        fontWeight:  FontWeight.w800,
                        color:       theme.primaryAccent,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            SizedBox(height: 36.h),

            // Done button
            GestureDetector(
              onTap: onDone,
              child: Container(
                width: double.infinity,
                height: 52.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    theme.primary,
                    theme.primaryLight,
                  ]),
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color:      theme.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset:     const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: ShaderMask(
                    shaderCallback: (b) => LinearGradient(
                      colors: [theme.accentGold, theme.accentGoldLight],
                    ).createShader(b),
                    child: Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize:   15.sp,
                        fontWeight: FontWeight.w700,
                        color:      Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}