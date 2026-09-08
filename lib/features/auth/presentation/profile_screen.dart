// // ============================================================
// //  profile_screen.dart
// //  Path: lib/features/profile/views/profile_screen.dart
// // ============================================================
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/widgets/change_password.dart';
// import 'package:riverpod_sm_practise/core/widgets/profile_widgets.dart';
// import 'package:riverpod_sm_practise/core/widgets/update_profile_sheet.dart';
// import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/profile_viewmodel.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
//
// class ProfileScreen extends ConsumerWidget {
//   /// Pass the logged-in UserModel from your auth state / shared pref.
//   final UserModel user;
//   const ProfileScreen({super.key, required this.user});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Watch reactive state (updates avatar/name after profile edit)
//     final state     = ref.watch(profileViewModelProvider(user));
//     final viewModel = ref.read(profileViewModelProvider(user).notifier);
//
//     return Scaffold(
//       backgroundColor: AppColorsNew.background,
//       body: CustomScrollView(
//         slivers: [
//
//           // ── Collapsible Hero App Bar ───────────────────────
//           SliverAppBar(
//             expandedHeight: 280.h,
//             pinned:          true,
//             elevation:       0,
//             backgroundColor: AppColorsNew.primary,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios_new_rounded,
//                   color: Colors.white, size: 20),
//               onPressed: () => Navigator.pop(context),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               // Hero header holds: logo pill + avatar + name + email
//               background: ProfileHeroHeader(user: state.user),
//             ),
//             // Rounded tab notch at the bottom of the app bar
//             bottom: PreferredSize(
//               preferredSize: const Size.fromHeight(0),
//               child: Container(
//                 height: 22.h,
//                 decoration: BoxDecoration(
//                   color: AppColorsNew.background,
//                   borderRadius:
//                   BorderRadius.vertical(top: Radius.circular(24.r)),
//                 ),
//               ),
//             ),
//           ),
//
//           // ── Scrollable Body ────────────────────────────────
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.w),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   SizedBox(height: 4.h),
//
//                   // ── Info Card ──────────────────────────────
//                   ProfileSectionCard(
//                     children: [
//                       ProfileInfoTile(
//                         icon:  Icons.person_outline_rounded,
//                         label: 'Full Name',
//                         value: state.user.name,
//                       ),
//                       const ProfileCardDivider(),
//                       ProfileInfoTile(
//                         icon:  Icons.email_outlined,
//                         label: 'Email',
//                         value: state.user.email,
//                       ),
//                       if (state.user.mobile != null &&
//                           state.user.mobile!.isNotEmpty) ...[
//                         const ProfileCardDivider(),
//                         ProfileInfoTile(
//                           icon:  Icons.phone_outlined,
//                           label: 'Mobile',
//                           value: state.user.mobile!,
//                         ),
//                       ],
//                     ],
//                   ),
//
//                   SizedBox(height: 24.h),
//
//                   // ── Account Settings section ───────────────
//                   const ProfileSectionLabel(label: 'Account Settings'),
//                   SizedBox(height: 12.h),
//
//                   ProfileSectionCard(
//                     children: [
//                       ProfileActionTile(
//                         icon:  Icons.edit_outlined,
//                         label: 'Update Profile',
//                         onTap: () => _openUpdateProfile(
//                             context, state.user, viewModel),
//                       ),
//                       const ProfileCardDivider(),
//                       ProfileActionTile(
//                         icon:  Icons.lock_reset_outlined,
//                         label: 'Change Password',
//                         onTap: () => _openChangePassword(
//                             context, state.user.email, viewModel),
//                       ),
//                     ],
//                   ),
//
//                   SizedBox(height: 24.h),
//
//                   // ── Logout ─────────────────────────────────
//                   ProfileLogoutButton(
//                     onTap: () {
//                       // TODO: call your auth viewmodel logout here
//                       // e.g. ref.read(authViewModelProvider.notifier).logout();
//                       //      context.go('/welcome');
//                     },
//                   ),
//
//                   SizedBox(height: 40.h),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── Bottom sheet helpers ─────────────────────────────────
//
//   void _openUpdateProfile(
//       BuildContext ctx, UserModel user, ProfileViewModel vm) {
//     showModalBottomSheet(
//       context:          ctx,
//       isScrollControlled: true,
//       backgroundColor:  Colors.transparent,
//       builder: (_) => UpdateProfileSheet(user: user, viewModel: vm),
//     );
//   }
//
//   void _openChangePassword(
//       BuildContext ctx, String email, ProfileViewModel vm) {
//     showModalBottomSheet(
//       context:          ctx,
//       isScrollControlled: true,
//       backgroundColor:  Colors.transparent,
//       builder: (_) => ChangePasswordSheet(email: email, viewModel: vm),
//     );
//   }
// }




































// ============================================================
//  profile_screen.dart  (UPDATED)
//  Path: lib/features/profile/views/profile_screen.dart
//
//  CHANGE: Logout button wired to loginViewModel.logout()
//  Shows confirmation dialog -> calls API -> navigates to /login
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/change_password.dart';
import 'package:riverpod_sm_practise/core/widgets/profile_widgets.dart';
import 'package:riverpod_sm_practise/core/widgets/update_profile_sheet.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/profile_viewmodel.dart';
import 'package:riverpod_sm_practise/features/profile_qr/profile_qr_screen.dart';

class ProfileScreen extends ConsumerWidget {
  final UserModel user;
  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme      = context.appTheme;
    final state      = ref.watch(profileViewModelProvider(user));
    final viewModel  = ref.read(profileViewModelProvider(user).notifier);
    final loginState = ref.watch(loginViewModelProvider);
    final loginVM    = ref.read(loginViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: theme.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight:  280.h,
            pinned:          true,
            elevation:       0,
            backgroundColor: theme.primary,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: ProfileHeroHeader(user: state.user),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(0),
              child: Container(
                height: 22.h,
                decoration: BoxDecoration(
                  color: theme.bg,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 4.h),

                  ProfileSectionCard(
                    children: [
                      ProfileInfoTile(icon: Icons.person_outline_rounded, label: 'Full Name', value: state.user.name),
                      const ProfileCardDivider(),
                      ProfileInfoTile(icon: Icons.email_outlined, label: 'Email', value: state.user.email),
                      if (state.user.mobile != null && state.user.mobile!.isNotEmpty) ...[
                        const ProfileCardDivider(),
                        ProfileInfoTile(icon: Icons.phone_outlined, label: 'Mobile', value: state.user.mobile!),
                      ],
                    ],
                  ),

                  SizedBox(height: 24.h),
                  const ProfileSectionLabel(label: 'Account Settings'),
                  SizedBox(height: 12.h),

                  ProfileSectionCard(
                    children: [
                      ProfileActionTile(
                        icon: Icons.edit_outlined,
                        label: 'Update Profile',
                        onTap: () => _openUpdateProfile(context, state.user, viewModel),
                      ),
                      const ProfileCardDivider(),
                      ProfileActionTile(
                        icon: Icons.lock_reset_outlined,
                        label: 'Change Password',
                        onTap: () => _openChangePassword(context, state.user.email, viewModel),
                      ),
                      const ProfileCardDivider(),
                      ProfileCompletionTile(
                        completionRatio: state.user.completionRatio,
                        onTap: () => Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (_, a, __) => const ProfileQRScreen(),
                            transitionsBuilder: (_, a, __, child) => FadeTransition(
                              opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
                              child: child,
                            ),
                            transitionDuration: const Duration(milliseconds: 260),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  // LOGOUT BUTTON — wired to real API
                  _LogoutButton(
                    isLoading: loginState.isLoggingOut,
                    onTap: () => _handleLogout(context, loginVM),
                  ),

                  SizedBox(
                      height:
                          40.h + MediaQuery.of(context).padding.bottom),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context, LoginViewModel loginVM) async {
    final theme = context.appTheme;
    // Step 1: Confirm with user
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        title: Text('Logout',
            style: TextStyle(fontSize: 18.sp, color: theme.textMain, fontWeight: FontWeight.w800)),
        content: Text('Are you sure you want to logout?',
            style: TextStyle(fontSize: 14.sp, color: theme.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel',
                style: TextStyle(color: theme.textSecondary, fontWeight: FontWeight.w600)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('Logout',
                style: TextStyle(color: const Color(0xFFD94F4F), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    // Step 2: Call logout API + clear state
    final remoteSucceeded = await loginVM.logout();

    if (!context.mounted) return;

    if (remoteSucceeded) {
      AppToast.success(context, 'Logged out successfully');
    } else {
      AppToast.error(context, 'Logged out, but the server could not be notified');
    }

    // Step 3: Navigate to login, remove all previous routes
    context.go('/login');
  }

  void _openUpdateProfile(BuildContext ctx, UserModel user, ProfileViewModel vm) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => UpdateProfileSheet(user: user, viewModel: vm),
    );
  }

  void _openChangePassword(BuildContext ctx, String email, ProfileViewModel vm) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChangePasswordSheet(email: email, viewModel: vm),
    );
  }
}

// Logout button widget — shows spinner while API runs
class _LogoutButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onTap;
  const _LogoutButton({required this.isLoading, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: isLoading ? null : onTap,
    borderRadius: BorderRadius.circular(16.r),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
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
          if (isLoading)
            SizedBox(
              width: 18.w, height: 18.w,
              child: const CircularProgressIndicator(
                  strokeWidth: 2, color: Color(0xFFD94F4F)),
            )
          else
            Icon(Icons.logout_rounded, color: const Color(0xFFD94F4F), size: 20.sp),
          SizedBox(width: 8.w),
          Text(
            isLoading ? 'Logging out...' : 'Logout',
            style: TextStyle(
                fontSize: 15.sp,
                color: const Color(0xFFD94F4F),
                fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ),
  );
}