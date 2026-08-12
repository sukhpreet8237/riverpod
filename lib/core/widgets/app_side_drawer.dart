//
// /////////// my original design
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/core/widgets/why_exhibit_section.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/all_events_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/news_feed_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/organiser_permission_dialog.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_Screen.dart';
// import 'package:riverpod_sm_practise/features/profile_qr/profile_qr_screen.dart';
// // import 'package:google_fonts/google_fonts.dart';
// import '../../features/auth/presentation/become_organiser_Screen.dart';
// import '../theme/app_colors.dart';
//
// class AppSideDrawer extends ConsumerWidget {
//   const AppSideDrawer({super.key});
//    @override
//    Widget build(BuildContext context, WidgetRef ref) {
//
//      final loginState = ref.watch(loginViewModelProvider);
//
//      final role = loginState.user?.role ?? "visitor";
//
//     return Drawer(
//       backgroundColor: AppColorsNew.background,
//       elevation: 0,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
//       ),
//       child: Column(
//         children: [
//           // ── HEADER ─────────────────────────────────────────────
//           _DrawerHeader(),
//
//           // ── MENU BODY ──────────────────────────────────────────
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.fromLTRB(14.w, 16.h, 14.w, 16.h),
//               children: [
//                 _SectionLabel('Account'),
//                 _DrawerTile(icon: Icons.person_outline,       title: 'User Profile',   onTap: () {
//
//                   Navigator.pop(context);
//                   context.push("/User-Profile");
//                 }),
//                 _DrawerTile(icon: Icons.bookmark_border,      title: 'Saved',          onTap: () {
//                   Navigator.pop(context);
//                   context.push("/Wishlist");
//
//                 }),
//                 _DrawerTile(icon: Icons.account_circle_outlined, title: 'Profile QR', onTap: () {
//                    Navigator.pop(context);
//                      Navigator.push(
//                         context,PageRouteBuilder(pageBuilder:(_, a, __) => const ProfileQRScreen(),
//                         transitionsBuilder: (_, a, __, child) => FadeTransition(
//                          opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
//                     child:   child,
//                ),
//               transitionDuration: const Duration(milliseconds: 260),
//               ),
//               );
//               },),
//
//                 _OrnamentDivider(),
//                 _SectionLabel("Business"),
//                 _DrawerTile(
//                   icon: Icons.add_business_rounded,
//                   title: "Add Exhibition",
//                   onTap: () {
//
//                     Navigator.pop(context);
//
//                     if (role == "ORGANISER") {
//
//                       context.push("/add-exhibition");
//
//                     } else {
//
//                       showDialog(
//                         context: context,
//                         builder: (_) =>
//                         const OrganiserPermissionDialog(),
//                       );
//
//                     }
//
//                   },
//                 ),
//                 _DrawerTile(
//                   icon: Icons.swap_horiz_rounded,
//                   title: "Change Role",
//                   onTap: () async {
//
//                     Navigator.pop(context);
//
//                     final selectedRole =
//                     await showModalBottomSheet<String>(
//                       context: context,
//                       isScrollControlled: true,
//                       builder: (_) =>
//                       const RoleSelectionBottomSheet(),
//                     );
//
//                     if (!context.mounted) return;
//
//                     if (selectedRole != null) {
//
//                       ScaffoldMessenger.of(context).showSnackBar(
//
//                         SnackBar(
//                           content: Text(
//                             "Role changed to $selectedRole",
//                           ),
//                         ),
//
//                       );
//
//                     }
//
//                   },
//                 ),
//
//                 _SectionLabel('Explore'),
//                 _DrawerTile(icon: Icons.event,title: 'Exhibitions',         onTap: () {}),
//                 _DrawerTile(
//                   icon:  Icons.design_services_outlined,
//                   title: 'Exhibition Services',
//                   onTap: () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       PageRouteBuilder(
//                         pageBuilder: (_, a, __) => const ExhibitionServicesScreen(),
//                         transitionsBuilder: (_, a, __, child) => FadeTransition(
//                           opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
//                           child: child,
//                         ),
//                         transitionDuration: const Duration(milliseconds: 260),
//                       ),
//                     );
//                   },
//                 ),
//                 _DrawerTile(icon: Icons.article_outlined,         title: 'News Feed',            onTap: () {
//                   Navigator.pop(context);
//                   context.push('/news-feed');
//                 }),
//
//                 _OrnamentDivider(),
//
//                 _SectionLabel('Support'),
//                 _DrawerTile(icon: Icons.privacy_tip_outlined,   title: 'Privacy Policy',     onTap: () {
//                   Navigator.pop(context);
//                    context.push("/Privacy-Policy");
//                 }),
//                 _DrawerTile(icon: Icons.description_outlined,   title: 'Terms & Conditions', onTap: () {
//                   Navigator.pop(context);
//                   context.push("/Terms-Conditions");
//                 }),
//                 _DrawerTile(
//                   icon:  Icons.support_agent,
//                   title: 'Support',
//                   onTap: () {
//                     Navigator.pop(context);       // close drawer
//                     context.push('/Support');     // navigate via GoRouter
//                   },
//                 ),
//
//                 _DrawerTile(icon: Icons.info_outline,           title: 'About App',          onTap: () {
//                   Navigator.pop(context);
//                   context.push('/Whyexhibitdetail');
//                 }),
//
//                 SizedBox(height: 24.h),
//
//                 Center(
//                   child: Text(
//                     'Version 1.0.0',
//                     style: TextStyle(
//                       fontSize: 10.sp,
//                       color: AppColorsNew.textMuted,
//                       letterSpacing: 0.8,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── HEADER ─────────────────────────────────────────────────────────────────
// class _DrawerHeader extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         gradient: AppColorsNew.navyGradient,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(24),
//           bottomRight: Radius.circular(24),
//         ),
//       ),
//       child: SafeArea(
//         bottom: false,
//         child: Padding(
//           padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Logo row
//               Row(
//                 children: [
//                   Container(
//                     width: 48,
//                     height: 48,
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.12),
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: AppColorsNew.gold.withOpacity(0.4),
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(9),
//                       child: Image.asset(
//                         "assets/images/AppIcon.png",
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 14.w),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Onexhib',
//                         style: TextStyle(
//                           fontSize: 18.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                           letterSpacing: 0.3,
//                         ),
//                       ),
//                       SizedBox(height: 2.h),
//                       Text(
//                         'Explore. Connect. Experience.',
//                         style: TextStyle(
//                           fontSize: 9.5.sp,
//                           color: Colors.white.withOpacity(0.55),
//                           letterSpacing: 0.3,
//                           fontStyle: FontStyle.italic,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//
//               SizedBox(height: 18.h),
//
//               // Gold rule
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
//               // Welcome row
//               Row(
//                 children: [
//                   Container(
//                     width: 32.w,
//                     height: 32.w,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColorsNew.gold.withOpacity(0.3),
//                           AppColorsNew.gold.withOpacity(0.1),
//                         ],
//                       ),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(Icons.person_outline,
//                         color: AppColorsNew.gold, size: 16.sp),
//                   ),
//                   SizedBox(width: 10.w),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Welcome Back 👋',
//                         style: TextStyle(
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                           letterSpacing: 0.2,
//                         ),
//                       ),
//                       Text(
//                         'Discover exhibitions near you',
//                         style: TextStyle(
//                           fontSize: 9.sp,
//                           color: Colors.white.withOpacity(0.5),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // ── SECTION LABEL ──────────────────────────────────────────────────────────
// class _SectionLabel extends StatelessWidget {
//   final String text;
//   const _SectionLabel(this.text);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.fromLTRB(4.w, 10.h, 0, 8.h),
//       child: Row(
//         children: [
//           Container(
//             width: 14.w,
//             height: 1.5,
//             decoration: BoxDecoration(
//               gradient: AppColorsNew.goldGradient,
//               borderRadius: BorderRadius.circular(1),
//             ),
//           ),
//           SizedBox(width: 6.w),
//           Text(
//             text.toUpperCase(),
//             style: TextStyle(
//               fontSize: 9.sp,
//               fontWeight: FontWeight.w800,
//               color: AppColorsNew.textMuted,
//               letterSpacing: 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── ORNAMENT DIVIDER ───────────────────────────────────────────────────────
// class _OrnamentDivider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 10.h),
//       child: Row(
//         children: [
//           Expanded(child: Divider(color: AppColorsNew.rule, height: 1)),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 10.w),
//             child: Text(
//               '✦',
//               style: TextStyle(color: AppColorsNew.gold, fontSize: 9.sp),
//             ),
//           ),
//           Expanded(child: Divider(color: AppColorsNew.rule, height: 1)),
//         ],
//       ),
//     );
//   }
// }
//
// // ── DRAWER TILE ────────────────────────────────────────────────────────────
// class _DrawerTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback onTap;
//
//   const _DrawerTile({
//     required this.icon,
//     required this.title,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 4.h),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(12.r),
//           onTap: onTap,
//           splashColor: AppColorsNew.primary.withOpacity(0.06),
//           highlightColor: AppColorsNew.primary.withOpacity(0.04),
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 9.h),
//             child: Row(
//               children: [
//                 // Icon container
//                 Container(
//                   width: 36,
//                   height: 36,
//                   decoration: BoxDecoration(
//                     color: AppColorsNew.primary.withOpacity(0.07),
//                     borderRadius: BorderRadius.circular(10.r),
//                     border: Border.all(
//                       color: AppColorsNew.primary.withOpacity(0.10),
//                       width: 1,
//                     ),
//                   ),
//                   child: Icon(icon, size: 17, color: AppColorsNew.primary),
//                 ),
//                 SizedBox(width: 13.w),
//                 Expanded(
//                   child: Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 13.sp,
//                       fontWeight: FontWeight.w600,
//                       color: AppColorsNew.dark,
//                       letterSpacing: 0.1,
//                     ),
//                   ),
//                 ),
//                 Icon(
//                   Icons.chevron_right_rounded,
//                   size: 16,
//                   color: AppColorsNew.rule,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
//
//


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/all_exhibitin_enm.dart';
import 'package:riverpod_sm_practise/core/widgets/why_exhibit_section.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/addexhibitionscreen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/all_events_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/news_feed_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/organiser_permission_dialog.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/exhibition_services/exhibition_services_Screen.dart';
import 'package:riverpod_sm_practise/features/scanner/qr_scanner_screen.dart';
// import 'package:google_fonts/google_fonts.dart';
import '../../features/auth/presentation/become_organiser_Screen.dart';
import 'app_toast.dart';
import 'delete_account_sheet.dart';

const _dangerColor = Color(0xFFD94F4F);

/// ── NEW THEME COLORS ────────────────────────────────────────────────────


class AppSideDrawer extends ConsumerWidget {
  const AppSideDrawer({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final theme = context.appTheme;
    final loginState = ref.watch(loginViewModelProvider);

    final role = loginState.user?.role ?? "visitor";

    return Drawer(
      backgroundColor: theme.bg,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
      ),
      child: Column(
        children: [
          // ── HEADER ─────────────────────────────────────────────
          _DrawerHeader(),

          // ── MENU BODY ──────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                14.w,
                16.h,
                14.w,
                16.h + MediaQuery.of(context).padding.bottom,
              ),
              children: [
                _SectionLabel('Account'),
                _DrawerTile(icon: Icons.person_outline,       title: 'User Profile',   onTap: () {

                  Navigator.pop(context);
                  context.push("/User-Profile");
                }),
                _CompleteProfileTile(
                  user: loginState.user,
                  onTap: () {
                    Navigator.pop(context);
                    context.push("/User-Profile");
                  },
                ),
                _DrawerTile(icon: Icons.bookmark_border,      title: 'Saved',          onTap: () {
                  Navigator.pop(context);
                  context.push("/Wishlist");

                }),
                _DrawerTile(icon: Icons.qr_code_scanner_rounded, title: 'Scan QR / Barcode', onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QrScannerScreen(),
                    ),
                  );
                }),
                _OrnamentDivider(),
                _SectionLabel("Business"),
                _DrawerTile(
                  icon: Icons.add_business_rounded,
                  title: "Add Exhibition",
                  onTap: () {

                    Navigator.pop(context);

                    if (role == "ORGANISER") {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddExhibitionScreen(),
                        ),
                      );

                    } else {

                      showDialog(
                        context: context,
                        builder: (_) =>
                        const OrganiserPermissionDialog(),
                      );

                    }

                  },
                ),

                _DrawerTile(
                  icon: Icons.event_note_outlined,
                  title: "My Exhibitions",
                  onTap: () {

                    Navigator.pop(context);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AllEventsScreen(
                          title: "My Exhibitions",
                          type: ExhibitionType.my,
                        ),
                      ),
                    );
                  },
                ),

                _DrawerTile(
                  icon: Icons.swap_horiz_rounded,
                  title: "Change Role",
                  onTap: () async {

                    Navigator.pop(context);

                    final selectedRole =
                    await showModalBottomSheet<String>(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) =>
                      const RoleSelectionBottomSheet(),
                    );

                    if (!context.mounted) return;

                    if (selectedRole != null) {

                      AppToast.success(context, "Role changed to $selectedRole");

                      if (selectedRole == "ORGANISER") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddExhibitionScreen(),
                          ),
                        );
                      }

                    }

                  },
                ),

                _SectionLabel('Explore'),
                _DrawerTile(
                  icon:  Icons.design_services_outlined,
                  title: 'Exhibition Services',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, a, __) => const ExhibitionServicesScreen(),
                        transitionsBuilder: (_, a, __, child) => FadeTransition(
                          opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
                          child: child,
                        ),
                        transitionDuration: const Duration(milliseconds: 260),
                      ),
                    );
                  },
                ),
                _DrawerTile(icon: Icons.article_outlined,         title: 'News Feed',            onTap: () {
                  Navigator.pop(context);
                  context.push('/news-feed');
                }),

                _OrnamentDivider(),

                _SectionLabel('Support'),
                _DrawerTile(icon: Icons.privacy_tip_outlined,   title: 'Privacy Policy',     onTap: () {
                  Navigator.pop(context);
                  context.push("/Privacy-Policy");
                }),
                _DrawerTile(icon: Icons.description_outlined,   title: 'Terms & Conditions', onTap: () {
                  Navigator.pop(context);
                  context.push("/Terms-Conditions");
                }),
                _DrawerTile(
                  icon:  Icons.support_agent,
                  title: 'Support',
                  onTap: () {
                    Navigator.pop(context);       // close drawer
                    context.push('/Support');     // navigate via GoRouter
                  },
                ),

                _DrawerTile(icon: Icons.info_outline,           title: 'About App',          onTap: () {
                  Navigator.pop(context);
                  context.push('/Whyexhibitdetail');
                }),

                _OrnamentDivider(),
                _SectionLabel('Danger Zone'),
                _DrawerTile(
                  icon: Icons.delete_outline_rounded,
                  title: 'Delete Account',
                  iconColor: _dangerColor,
                  titleColor: _dangerColor,
                  onTap: () {
                    Navigator.pop(context);
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => const DeleteAccountSheet(),
                    );
                  },
                ),

                SizedBox(height: 24.h),

                Center(
                  child: Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: theme.textSecondary,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── HEADER ─────────────────────────────────────────────────────────────────
class _DrawerHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: theme.navyGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo row — icon only, no wordmark
              Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(.08),
                    border: Border.all(
                      color: theme.accentGold,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.accentGold.withOpacity(.20),
                        blurRadius: 30,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Image.asset(
                      "assets/images/AppIcon.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18.h),

              // Gold rule
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.accentGold.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              SizedBox(height: 14.h),

              // Welcome row
              Row(
                children: [
                  Container(
                    width: 32.w,
                    height: 32.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          theme.accentGold.withOpacity(0.3),
                          theme.accentGold.withOpacity(0.1),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.person_outline,
                        color: theme.accentGold, size: 16.sp),
                  ),
                  SizedBox(width: 10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Back 👋',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.2,
                        ),
                      ),
                      Text(
                        'Discover exhibitions near you',
                        style: TextStyle(
                          fontSize: 9.sp,
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── SECTION LABEL ──────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(4.w, 10.h, 0, 8.h),
      child: Row(
        children: [
          Container(
            width: 14.w,
            height: 1.5,
            decoration: BoxDecoration(
              gradient: theme.goldGradient,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
          SizedBox(width: 6.w),
          Text(
            text.toUpperCase(),
            style: TextStyle(
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: theme.textSecondary,
              letterSpacing: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ── ORNAMENT DIVIDER ───────────────────────────────────────────────────────
class _OrnamentDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          Expanded(child: Divider(color: theme.border, height: 1)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              '✦',
              style: TextStyle(color: theme.accentGold, fontSize: 9.sp),
            ),
          ),
          Expanded(child: Divider(color: theme.border, height: 1)),
        ],
      ),
    );
  }
}

// ── COMPLETE PROFILE TILE ────────────────────────────────────────────────
class _CompleteProfileTile extends StatelessWidget {
  final UserModel? user;
  final VoidCallback onTap;

  const _CompleteProfileTile({
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final pct = user?.completionRatio ?? 0.0;
    final isComplete = user?.isProfileComplete ?? false;
    final badgeColor = isComplete
        ? theme.sage
        : pct > 0.6
            ? theme.accentGold
            : _dangerColor;

    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: onTap,
          splashColor: theme.primary.withOpacity(0.06),
          highlightColor: theme.primary.withOpacity(0.04),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 9.h),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: badgeColor.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: badgeColor.withOpacity(0.15), width: 1),
                  ),
                  child: Icon(
                    isComplete
                        ? Icons.verified_outlined
                        : Icons.account_circle_outlined,
                    size: 17,
                    color: badgeColor,
                  ),
                ),
                SizedBox(width: 13.w),
                Expanded(
                  child: Text(
                    'Complete Your Profile',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: badgeColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    isComplete ? 'Done' : '${(pct * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                      color: badgeColor,
                    ),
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

// ── DRAWER TILE ────────────────────────────────────────────────────────────
class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? titleColor;

  const _DrawerTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final resolvedIconColor = iconColor ?? theme.primaryAccent;
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: onTap,
          splashColor: theme.primary.withOpacity(0.06),
          highlightColor: theme.primary.withOpacity(0.04),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 9.h),
            child: Row(
              children: [
                // Icon container
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: resolvedIconColor.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: resolvedIconColor.withOpacity(0.10),
                      width: 1,
                    ),
                  ),
                  child: Icon(icon, size: 17, color: resolvedIconColor),
                ),
                SizedBox(width: 13.w),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? theme.textMain,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: theme.border,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}