
/// My original design

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthFormContainer.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthHeader.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthScaffold.dart';
import 'package:riverpod_sm_practise/core/widgets/app_text_field.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;
    final state = ref.watch(loginViewModelProvider);
    final viewModel = ref.read(loginViewModelProvider.notifier);

    return AuthScaffold(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
             children: [

               /// Header
               AuthHeader(
                 title:"Welcome Back",
                 subtitle: "Sign in to continue your journey",
                 onBack: () => context.pop(),
               ),

               SizedBox(height: 48.h),

               /// Form Card
                AuthFormContainer(
                  child: Column(
                    children: [
                      AppTextField(
                        controller: viewModel.emailController,
                        label: "Email",
                        hint: "name@example.com",
                        icon: Icons.email_outlined,
                        errorText: state.emailError,
                      ),

                      SizedBox(height: 18.h),

                      AppTextField(
                         controller: viewModel.passwordController,
                         label: "Password",
                         hint: "Enter your Password",
                         icon: Icons.lock_outline,
                        isPassword: true,
                        isPasswordVisible: state.isPasswordVisible,
                        onTogglePassword: viewModel.togglePasswordVisibility,
                        errorText: state.passwordError,
                          ),

                      SizedBox(height: 8.h),

                      /// Remember Me + Forgot Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: viewModel.toggleRememberMe,
                            behavior: HitTestBehavior.opaque,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  width: 19.w,
                                  height: 19.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.r),
                                    gradient: state.rememberMe ? theme.goldGradient : null,
                                    color: state.rememberMe ? null : Colors.transparent,
                                    border: Border.all(
                                      color: state.rememberMe
                                          ? Colors.transparent
                                          : theme.textSecondary.withOpacity(0.5),
                                      width: 1.4,
                                    ),
                                  ),
                                  child: state.rememberMe
                                      ? const Icon(Icons.check_rounded,
                                          size: 14, color: Colors.white)
                                      : null,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  "Remember Me",
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: theme.textSecondary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () => context.push('/forgot-password'),
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: theme.primaryAccent,
                                fontWeight: FontWeight.w600,
                              )
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 28.h),

                      /// Login Button
                      PrimaryButton(
                        title: "Login",
                        isLoading: state.isLoading,
                        onTap: state.isLoading
                            ? null
                            : () async {
                          FocusScope.of(context).unfocus();

                          if (!viewModel.validateFields()) {
                            AppToast.error(
                              context,
                              "Please fix the highlighted fields",
                            );
                            return;
                          }

                          final success = await viewModel.loginUser();

                          if (!context.mounted) return;

                          if (success) {
                            debugPrint(
                              '''
                                  ============== LOGIN SUCCESS ==============
                                  Email : ${viewModel.emailController.text}
                                  User  : ${state.user?.name}
                                  ==========================================
                              ''',
                            );

                            AppToast.success(context, "Login successful");
                            context.pushReplacement('/congratulations');
                          } else {
                            final freshError =
                                ref.read(loginViewModelProvider).errorMessage;
                            AppToast.error(context, freshError ?? "Login failed");
                          }
                        },
                      )
                    ],
                  ),
                ),

               SizedBox(height: 32.h),

               /// Divider
               Row(
                 children: [
                   Expanded(
                     child: Divider(
                       color: theme.textSecondary.withOpacity(0.3),
                       thickness: 1,
                     ),
                   ),

                   Padding(
                     padding: EdgeInsets.symmetric(horizontal: 12.w),
                     child: Text(
                       "or",
                       style: TextStyle(
                         fontSize: 13.sp,
                         color: theme.textSecondary,
                       ),
                     )
                   ),
                   Expanded(
                     child: Divider(

                         color: theme.textSecondary.withOpacity(0.3),
                         thickness: 1,
                       ),
                     ),

                 ],
               ),

               SizedBox(height: 28.h),

               /// Sign up Redirect
               ///
               Center(
                 child: GestureDetector(
                   onTap: () => context.push('/signup'),
                   child: RichText(text: TextSpan(
                     style: TextStyle(
                       fontSize: 14.sp,
                       color: theme.textSecondary,
                     ),
                     children: [
                       const TextSpan(
                         text: "Don't have an account? ",
                       ),
                       TextSpan(
                         text: "Sign Up",
                         style: TextStyle(
                           color: theme.primaryAccent,
                           fontWeight: FontWeight.w600,
                         ),
                       ),
                     ]
                   )),
                 ),
               ),
               SizedBox(height: 40.h),

             ],
          ),
        )
    );
  }
}






//
// // ════════════════════════════════════════════════════════════════════════════
// //  LOGIN SCREEN — VERSION 1: NAVY × ANTIQUE GOLD
// //  Self-contained — zero Container color+decoration conflicts
// // ════════════════════════════════════════════════════════════════════════════
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
//
// class _C {
//   static const primary    = Color(0xFF0D2B52);
//   static const secondary  = Color(0xFF0D4494);
//   static const gold       = Color(0xFFC9A84C);
//   static const goldLight  = Color(0xFFE8C97A);
//   static const background = Color(0xFFF7F3EC);
//   static const surface    = Color(0xFFFFFFFF);
//   static const dark       = Color(0xFF1A1A1A);
//   static const textLight  = Color(0xFF6B6560);
//   static const textMuted  = Color(0xFFADA49A);
//   static const border     = Color(0xFFEDE8DF);
//
//   static const LinearGradient navyGrad = LinearGradient(
//     colors: [Color(0xFF0D2B52), Color(0xFF0D4494)],
//     begin: Alignment.topLeft, end: Alignment.bottomRight,
//   );
//   static const LinearGradient goldGrad = LinearGradient(
//     colors: [Color(0xFFC9A84C), Color(0xFFE8C97A)],
//     begin: Alignment.centerLeft, end: Alignment.centerRight,
//   );
// }
//
// // ── Main Screen ──────────────────────────────────────────────────────────────
//
// class LoginScreenNavyGold extends ConsumerWidget {
//   const LoginScreenNavyGold({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state     = ref.watch(loginViewModelProvider);
//     final viewModel = ref.read(loginViewModelProvider.notifier);
//
//     return Scaffold(
//       backgroundColor: _C.background,
//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             SliverToBoxAdapter(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _TopBand(),
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 24.w),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 8.h),
//                         _Header(
//                           title: "Welcome Back",
//                           subtitle: "Sign in to continue your journey",
//                           onBack: () => context.pop(),
//                         ),
//                         SizedBox(height: 36.h),
//                         _FormCard(
//                           child: Column(
//                             children: [
//                               _Field(
//                                 controller: viewModel.emailController,
//                                 label: "Email Address",
//                                 hint: "name@example.com",
//                                 icon: Icons.email_outlined,
//                                 keyboardType: TextInputType.emailAddress,
//                                 errorText: state.emailError,
//                               ),
//                               SizedBox(height: 18.h),
//                               _Field(
//                                 controller: viewModel.passwordController,
//                                 label: "Password",
//                                 hint: "Enter your password",
//                                 icon: Icons.lock_outline_rounded,
//                                 isPassword: true,
//                                 isPasswordVisible: state.isPasswordVisible,
//                                 onTogglePassword: viewModel.togglePasswordVisibility,
//                                 errorText: state.passwordError,
//                               ),
//                               SizedBox(height: 10.h),
//                               Align(
//                                 alignment: Alignment.centerRight,
//                                 child: GestureDetector(
//                                   onTap: () {},
//                                   child: Text(
//                                     "Forgot Password?",
//                                     style: TextStyle(
//                                       fontSize: 13.sp,
//                                       color: _C.gold,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(height: 28.h),
//                               _SubmitButton(
//                                 text: state.isLoading ? "Signing In..." : "Log In",
//                                 isLoading: state.isLoading,
//                                 onPressed: state.isLoading
//                                     ? null
//                                     : () async {
//                                   if (viewModel.validateFields()) {
//                                     final success = await viewModel.loginUser();
//                                     if (success && context.mounted) {
//                                       context.pushReplacement('/congratulations');
//                                     } else if (context.mounted && state.errorMessage != null) {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text(state.errorMessage ?? 'Login failed'),
//                                           backgroundColor: _C.primary,
//                                           behavior: SnackBarBehavior.floating,
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(12),
//                                           ),
//                                         ),
//                                       );
//                                     }
//                                   }
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(height: 32.h),
//                         _OrDivider(),
//                         SizedBox(height: 28.h),
//                         Center(
//                           child: GestureDetector(
//                             onTap: () => context.push('/signup'),
//                             child: RichText(
//                               text: TextSpan(
//                                 style: TextStyle(fontSize: 14.sp, color: _C.textLight),
//                                 children: [
//                                   const TextSpan(text: "Don't have an account? "),
//                                   TextSpan(
//                                     text: "Sign Up",
//                                     style: TextStyle(
//                                       color: _C.gold,
//                                       fontWeight: FontWeight.w700,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 40.h),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ── Top Band ──────────────────────────────────────────────────────────────────
//
// class _TopBand extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         DecoratedBox(
//           decoration: const BoxDecoration(gradient: _C.navyGrad),
//           child: const SizedBox(width: double.infinity, height: 6),
//         ),
//         Positioned(
//           left: 0, right: 0, top: 0,
//           child: Center(
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFFC9A84C), Color(0xFFE8C97A)],
//                 ),
//                 borderRadius: BorderRadius.circular(3),
//               ),
//               child: const SizedBox(width: 60, height: 6),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Header ────────────────────────────────────────────────────────────────────
//
// class _Header extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final VoidCallback? onBack;
//
//   const _Header({required this.title, required this.subtitle, this.onBack});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (onBack != null)
//           GestureDetector(
//             onTap: onBack,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 color: _C.surface,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: _C.border),
//                 boxShadow: [
//                   BoxShadow(
//                     color: _C.primary.withOpacity(0.06),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: const SizedBox(
//                 width: 40, height: 40,
//                 child: Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: _C.primary),
//               ),
//             ),
//           ),
//         SizedBox(height: 20.h),
//         DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Color(0xFFC9A84C), Color(0xFFE8C97A)],
//             ),
//             borderRadius: BorderRadius.circular(2),
//           ),
//           child: const SizedBox(width: 36, height: 3),
//         ),
//         SizedBox(height: 10.h),
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 28.sp, fontWeight: FontWeight.w700,
//             color: _C.primary, letterSpacing: -0.3,
//           ),
//         ),
//         SizedBox(height: 6.h),
//         Text(
//           subtitle,
//           style: TextStyle(fontSize: 13.sp, color: _C.textLight, height: 1.5),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Form Card ─────────────────────────────────────────────────────────────────
//
// class _FormCard extends StatelessWidget {
//   final Widget child;
//   const _FormCard({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return DecoratedBox(
//       decoration: BoxDecoration(
//         color: _C.surface,
//         borderRadius: BorderRadius.circular(24.r),
//         border: Border.all(color: _C.border),
//         boxShadow: [
//           BoxShadow(
//             color: _C.primary.withOpacity(0.07),
//             blurRadius: 30, offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(22.w),
//         child: child,
//       ),
//     );
//   }
// }
//
// // ── Text Field ────────────────────────────────────────────────────────────────
//
// class _Field extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final String hint;
//   final IconData icon;
//   final bool isPassword;
//   final bool isPasswordVisible;
//   final VoidCallback? onTogglePassword;
//   final TextInputType keyboardType;
//   final Function(String)? onChanged;
//   final String? errorText;
//
//   const _Field({
//     required this.controller, required this.label,
//     required this.hint, required this.icon,
//     this.isPassword = false, this.isPasswordVisible = false,
//     this.onTogglePassword, this.keyboardType = TextInputType.text,
//     this.onChanged, this.errorText,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final hasError = errorText != null;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 13.sp, fontWeight: FontWeight.w600,
//             color: _C.dark, letterSpacing: 0.2,
//           ),
//         ),
//         SizedBox(height: 8.h),
//         TextField(
//           controller: controller,
//           keyboardType: keyboardType,
//           obscureText: isPassword && !isPasswordVisible,
//           onChanged: onChanged,
//           style: TextStyle(fontSize: 14.sp, color: _C.dark),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(fontSize: 13.sp, color: _C.textMuted),
//             errorText: errorText,
//             errorStyle: TextStyle(fontSize: 11.sp, color: Colors.red.shade400),
//             prefixIcon: Icon(icon, color: hasError ? Colors.red.shade300 : _C.primary, size: 20),
//             suffixIcon: isPassword
//                 ? IconButton(
//               icon: Icon(
//                 isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
//                 color: _C.primary, size: 20,
//               ),
//               onPressed: onTogglePassword,
//             )
//                 : null,
//             filled: true,
//             fillColor: _C.background,
//             contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14.r),
//               borderSide: BorderSide(
//                 color: hasError ? Colors.red.shade200 : _C.border, width: 1.2,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14.r),
//               borderSide: const BorderSide(color: _C.gold, width: 1.5),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14.r),
//               borderSide: BorderSide(color: Colors.red.shade300, width: 1.2),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14.r),
//               borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Submit Button ─────────────────────────────────────────────────────────────
//
// class _SubmitButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//
//   const _SubmitButton({required this.text, required this.onPressed, this.isLoading = false});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity, height: 54,
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//           gradient: onPressed == null
//               ? LinearGradient(colors: [_C.primary.withOpacity(0.5), _C.secondary.withOpacity(0.5)])
//               :  _C.navyGrad,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: onPressed != null
//               ? [BoxShadow(color: _C.primary.withOpacity(0.30), blurRadius: 18, offset: const Offset(0, 6))]
//               : [],
//         ),
//         child: ElevatedButton(
//           onPressed: onPressed,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             elevation: 0,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           ),
//           child: isLoading
//               ? const SizedBox(
//             width: 22, height: 22,
//             child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
//           )
//               : Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 text,
//                 style: TextStyle(
//                   fontSize: 15.sp, fontWeight: FontWeight.w700,
//                   color: Colors.white, letterSpacing: 0.5,
//                 ),
//               ),
//               SizedBox(width: 8.w),
//               const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // ── Or Divider ────────────────────────────────────────────────────────────────
//
// class _OrDivider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: DecoratedBox(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.transparent, _C.textLight.withOpacity(0.25)],
//               ),
//             ),
//             child: const SizedBox(height: 1),
//           ),
//         ),
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 14.w),
//           child: DecoratedBox(
//             decoration: BoxDecoration(
//               color: _C.border,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
//               child: Text(
//                 "or",
//                 style: TextStyle(fontSize: 12.sp, color: _C.textLight, fontWeight: FontWeight.w500),
//               ),
//             ),
//           ),
//         ),
//         Expanded(
//           child: DecoratedBox(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [_C.textLight.withOpacity(0.25), Colors.transparent],
//               ),
//             ),
//             child: const SizedBox(height: 1),
//           ),
//         ),
//       ],
//     );
//   }
// }










// // ════════════════════════════════════════════════════════════════════════════
// //  LOGIN SCREEN — VERSION 2: TEAL × CORAL × IVORY
// //  Self-contained — zero Container color+decoration conflicts
// // ════════════════════════════════════════════════════════════════════════════
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
//
// class _CT {
//   static const primary      = Color(0xFF00897B);
//   static const primaryLight = Color(0xFF4DB6AC);
//   static const accent       = Color(0xFFFF6B6B);
//   static const highlight    = Color(0xFFFFCA28);
//   static const background   = Color(0xFFFAF9F7);
//   static const surface      = Color(0xFFFFFFFF);
//   static const surfaceBlue  = Color(0xFFE0F4F1);
//   static const surfaceAlt   = Color(0xFFF0FBF9);
//   static const dark         = Color(0xFF1C2B2A);
//   static const textMid      = Color(0xFF4A6360);
//   static const textLight    = Color(0xFF8DA5A3);
//   static const border       = Color(0xFFD5ECEA);
//
//   static const LinearGradient tealGrad = LinearGradient(
//     colors: [Color(0xFF00897B), Color(0xFF26A69A)],
//     begin: Alignment.centerLeft, end: Alignment.centerRight,
//   );
//   static const LinearGradient coralGrad = LinearGradient(
//     colors: [Color(0xFFFF6B6B), Color(0xFFFF9F9F)],
//     begin: Alignment.centerLeft, end: Alignment.centerRight,
//   );
// }
//
// // ── Main Screen ──────────────────────────────────────────────────────────────
//
// class LoginScreenTealLight extends ConsumerWidget {
//   const LoginScreenTealLight({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state     = ref.watch(loginViewModelProvider);
//     final viewModel = ref.read(loginViewModelProvider.notifier);
//
//     return Scaffold(
//       backgroundColor: _CT.background,
//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             SliverToBoxAdapter(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   // ── Curved top strip ─────────────────────────────────────
//                   _CurvedTopStrip(),
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 22.w),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//
//                         SizedBox(height: 4.h),
//
//                         _Header(
//                           title: "Welcome Back",
//                           subtitle: "Sign in to continue your journey",
//                           onBack: () => context.pop(),
//                         ),
//
//                         SizedBox(height: 30.h),
//
//                         // ── Greeting card ─────────────────────────────────
//                         _GreetingCard(),
//
//                         SizedBox(height: 22.h),
//
//                         // ── Form Card ─────────────────────────────────────
//                         _FormCard(
//                           child: Column(
//                             children: [
//
//                               _Field(
//                                 controller: viewModel.emailController,
//                                 label: "Email Address",
//                                 hint: "name@example.com",
//                                 icon: Icons.alternate_email_rounded,
//                                 keyboardType: TextInputType.emailAddress,
//                                 errorText: state.emailError,
//                               ),
//
//                               SizedBox(height: 16.h),
//
//                               _Field(
//                                 controller: viewModel.passwordController,
//                                 label: "Password",
//                                 hint: "Enter your password",
//                                 icon: Icons.lock_outline_rounded,
//                                 isPassword: true,
//                                 isPasswordVisible: state.isPasswordVisible,
//                                 onTogglePassword: viewModel.togglePasswordVisibility,
//                                 errorText: state.passwordError,
//                               ),
//
//                               SizedBox(height: 10.h),
//
//                               Align(
//                                 alignment: Alignment.centerRight,
//                                 child: GestureDetector(
//                                   onTap: () {},
//                                   child: Text(
//                                     "Forgot Password?",
//                                     style: TextStyle(
//                                       fontSize: 13.sp,
//                                       color: _CT.accent,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//
//                               SizedBox(height: 26.h),
//
//                               _SubmitButton(
//                                 text: state.isLoading ? "Signing In..." : "Log In",
//                                 isLoading: state.isLoading,
//                                 onPressed: state.isLoading
//                                     ? null
//                                     : () async {
//                                   if (viewModel.validateFields()) {
//                                     final success = await viewModel.loginUser();
//                                     if (success && context.mounted) {
//                                       context.pushReplacement('/congratulations');
//                                     } else if (context.mounted && state.errorMessage != null) {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text(state.errorMessage ?? 'Login failed'),
//                                           backgroundColor: _CT.accent,
//                                           behavior: SnackBarBehavior.floating,
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(12),
//                                           ),
//                                         ),
//                                       );
//                                     }
//                                   }
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//
//                         SizedBox(height: 28.h),
//
//                         _OrDivider(),
//
//                         SizedBox(height: 24.h),
//
//                         Center(
//                           child: GestureDetector(
//                             onTap: () => context.push('/signup'),
//                             child: RichText(
//                               text: TextSpan(
//                                 style: TextStyle(fontSize: 14.sp, color: _CT.textLight),
//                                 children: [
//                                   const TextSpan(text: "Don't have an account? "),
//                                   TextSpan(
//                                     text: "Sign Up",
//                                     style: TextStyle(
//                                       color: _CT.primary,
//                                       fontWeight: FontWeight.w700,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         SizedBox(height: 40.h),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ── Curved Top Strip ──────────────────────────────────────────────────────────
//
// class _CurvedTopStrip extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 12,
//       child: Stack(
//         children: [
//           DecoratedBox(
//             decoration: const BoxDecoration(gradient: _CT.tealGrad),
//             child: const SizedBox(width: double.infinity, height: 12),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 color: _CT.background,
//                 borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//               ),
//               child: const SizedBox(width: double.infinity, height: 6),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Greeting Card ─────────────────────────────────────────────────────────────
//
// class _GreetingCard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return DecoratedBox(
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFFE0F4F1), Color(0xFFF0FBF9)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20.r),
//         border: Border.all(color: _CT.border),
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
//         child: Row(
//           children: [
//             DecoratedBox(
//               decoration: BoxDecoration(
//                 color: _CT.surface,
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: _CT.primary.withOpacity(0.12),
//                     blurRadius: 12,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(10),
//                 child: Icon(Icons.waving_hand_rounded,
//                     color: _CT.highlight, size: 22),
//               ),
//             ),
//             SizedBox(width: 14.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Good to see you again!",
//                     style: TextStyle(
//                       fontSize: 13.sp,
//                       fontWeight: FontWeight.w700,
//                       color: _CT.dark,
//                     ),
//                   ),
//                   SizedBox(height: 3.h),
//                   Text(
//                     "Your exhibitions are waiting for you.",
//                     style: TextStyle(fontSize: 11.sp, color: _CT.textMid),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ── Header ────────────────────────────────────────────────────────────────────
//
// class _Header extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final VoidCallback? onBack;
//
//   const _Header({required this.title, required this.subtitle, this.onBack});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (onBack != null)
//           GestureDetector(
//             onTap: onBack,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 color: _CT.surfaceBlue,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: _CT.border),
//               ),
//               child: const SizedBox(
//                 width: 40, height: 40,
//                 child: Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: _CT.primary),
//               ),
//             ),
//           ),
//         SizedBox(height: 18.h),
//         // Teal + coral double-pill accent
//         Row(
//           children: [
//             DecoratedBox(
//               decoration: BoxDecoration(
//                 gradient:  _CT.tealGrad,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//               child: const SizedBox(width: 28, height: 4),
//             ),
//             SizedBox(width: 4.w),
//             DecoratedBox(
//               decoration: BoxDecoration(
//                 gradient:  _CT.coralGrad,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//               child: const SizedBox(width: 8, height: 4),
//             ),
//           ],
//         ),
//         SizedBox(height: 10.h),
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 26.sp, fontWeight: FontWeight.w700,
//             color: _CT.dark, letterSpacing: -0.2,
//           ),
//         ),
//         SizedBox(height: 5.h),
//         Text(
//           subtitle,
//           style: TextStyle(fontSize: 13.sp, color: _CT.textMid, height: 1.5),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Form Card ─────────────────────────────────────────────────────────────────
//
// class _FormCard extends StatelessWidget {
//   final Widget child;
//   const _FormCard({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return DecoratedBox(
//       decoration: BoxDecoration(
//         color: _CT.surface,
//         borderRadius: BorderRadius.circular(24.r),
//         border: Border.all(color: _CT.border),
//         boxShadow: [
//           BoxShadow(
//             color: _CT.primary.withOpacity(0.07),
//             blurRadius: 28, offset: const Offset(0, 6),
//           ),
//           BoxShadow(
//             color: _CT.accent.withOpacity(0.04),
//             blurRadius: 12, offset: const Offset(-4, -2),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(20.w),
//         child: child,
//       ),
//     );
//   }
// }
//
// // ── Text Field ────────────────────────────────────────────────────────────────
//
// class _Field extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final String hint;
//   final IconData icon;
//   final bool isPassword;
//   final bool isPasswordVisible;
//   final VoidCallback? onTogglePassword;
//   final TextInputType keyboardType;
//   final Function(String)? onChanged;
//   final String? errorText;
//
//   const _Field({
//     required this.controller, required this.label,
//     required this.hint, required this.icon,
//     this.isPassword = false, this.isPasswordVisible = false,
//     this.onTogglePassword, this.keyboardType = TextInputType.text,
//     this.onChanged, this.errorText,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final hasError = errorText != null;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 13.sp, fontWeight: FontWeight.w600, color: _CT.dark,
//           ),
//         ),
//         SizedBox(height: 7.h),
//         TextField(
//           controller: controller,
//           keyboardType: keyboardType,
//           obscureText: isPassword && !isPasswordVisible,
//           onChanged: onChanged,
//           style: TextStyle(fontSize: 14.sp, color: _CT.dark),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(fontSize: 13.sp, color: _CT.textLight),
//             errorText: errorText,
//             errorStyle: TextStyle(fontSize: 11.sp, color: Colors.red.shade400),
//             prefixIcon: Icon(icon,
//                 color: hasError ? Colors.red.shade300 : _CT.primary, size: 20),
//             suffixIcon: isPassword
//                 ? IconButton(
//               icon: Icon(
//                 isPasswordVisible
//                     ? Icons.visibility_outlined
//                     : Icons.visibility_off_outlined,
//                 color: _CT.primaryLight, size: 20,
//               ),
//               onPressed: onTogglePassword,
//             )
//                 : null,
//             filled: true,
//             fillColor: _CT.background,
//             contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(13.r),
//               borderSide: BorderSide(
//                 color: hasError ? Colors.red.shade200 : _CT.border, width: 1.2,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(13.r),
//               borderSide: const BorderSide(color: _CT.primary, width: 1.6),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(13.r),
//               borderSide: BorderSide(color: Colors.red.shade300, width: 1.2),
//             ),
//             focusedErrorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(13.r),
//               borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Submit Button ─────────────────────────────────────────────────────────────
//
// class _SubmitButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//
//   const _SubmitButton({required this.text, required this.onPressed, this.isLoading = false});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity, height: 54,
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//           gradient: onPressed == null
//               ? LinearGradient(colors: [
//             _CT.primary.withOpacity(0.5),
//             _CT.primaryLight.withOpacity(0.5),
//           ])
//               :  _CT.tealGrad,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: onPressed != null
//               ? [BoxShadow(color: _CT.primary.withOpacity(0.28), blurRadius: 18, offset: const Offset(0, 6))]
//               : [],
//         ),
//         child: ElevatedButton(
//           onPressed: onPressed,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             elevation: 0,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           ),
//           child: isLoading
//               ? const SizedBox(
//             width: 22, height: 22,
//             child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
//           )
//               : Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 text,
//                 style: TextStyle(
//                   fontSize: 15.sp, fontWeight: FontWeight.w700,
//                   color: Colors.white, letterSpacing: 0.5,
//                 ),
//               ),
//               SizedBox(width: 8.w),
//               const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // ── Or Divider ────────────────────────────────────────────────────────────────
//
// class _OrDivider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: DecoratedBox(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.transparent, _CT.textLight.withOpacity(0.3)],
//               ),
//             ),
//             child: const SizedBox(height: 1),
//           ),
//         ),
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 14.w),
//           child: DecoratedBox(
//             decoration: BoxDecoration(
//               color: _CT.surfaceBlue,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(color: _CT.border),
//             ),
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
//               child: Text(
//                 "or",
//                 style: TextStyle(
//                   fontSize: 12.sp, color: _CT.textMid, fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Expanded(
//           child: DecoratedBox(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [_CT.textLight.withOpacity(0.3), Colors.transparent],
//               ),
//             ),
//             child: const SizedBox(height: 1),
//           ),
//         ),
//       ],
//     );
//   }
// }