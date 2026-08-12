/// My original signup screen code

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthFormContainer.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthHeader.dart';
import 'package:riverpod_sm_practise/core/widgets/AuthScaffold.dart';
import 'package:riverpod_sm_practise/core/widgets/app_search_dropdown.dart';
import 'package:riverpod_sm_practise/features/auth/model/location_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/location_viewmodel.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/theme/app_colors.dart';
import '../viewmodel/signup_viewmodel.dart';

class SignUpScreen extends ConsumerWidget {
  const SignUpScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.appTheme;
    final state = ref.watch(signUpViewModelProvider);
    final viewModel = ref.read(signUpViewModelProvider.notifier);

    final locationState = ref.watch(locationProvider);
    final locationVM = ref.read(locationProvider.notifier);

    return AuthScaffold(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            AuthHeader(
              title: "Create Account",
              subtitle: "Sign up to get started with exhibitions",
              onBack: () => context.pop(),
            ),

            SizedBox(height: 40.h),

            AuthFormContainer(
              child: Column(
                children: [

                  AppTextField(
                    controller: viewModel.nameController,
                    label: "Full Name",
                    hint: "Enter your full name",
                    icon: Icons.person_outline,
                    errorText: state.nameError,
                  ),

                  SizedBox(height: 16.h),

                  AppTextField(
                    controller: viewModel.phoneController,
                    label: "Phone Number",
                    hint: "Enter phone number",
                    icon: Icons.phone_outlined,
                    errorText: state.phoneError,
                  ),

                  SizedBox(height: 16.h),

                  /// COUNTRY DROPDOWN
                  AppSearchDropdown<Country>(
                    label: "Country",
                    hint: "Select Country",

                    selectedItem:
                    locationState.selectedCountry,

                    items: locationState.countries,

                    itemAsString: (country) =>
                    country.name,

                    onChanged: (country) {
                      if (country != null) {
                        locationVM.selectCountry(country);
                      }
                    },
                  ),

                  SizedBox(height: 16.h),

                  /// STATE DROPDOWN
                  AppSearchDropdown<StateModel>(
                    label: "State",
                    hint: "Select State",

                    selectedItem:
                    locationState.selectedState,

                    items: locationState.states,

                    itemAsString: (state) =>
                    state.name,

                    onChanged: (state) {
                      if (state != null) {
                        locationVM.selectState(state);
                      }
                    },
                  ),

                  SizedBox(height: 16.h),

                  /// CITY DROPDOWN
                  AppSearchDropdown<City>(
                    label: "City",
                    hint: "Select City",

                    selectedItem:
                    locationState.selectedCity,

                    items: locationState.cities,

                    itemAsString: (city) =>
                    city.name,

                    onChanged: (city) {
                      if (city != null) {
                        locationVM.selectCity(city);
                      }
                    },
                  ),


                  SizedBox(height: 16.h),

                  Text(
                    "Role",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.textMain,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  Container(
                    decoration: BoxDecoration(
                      color: theme.surface,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: theme.border,
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: state.selectedRole,
                        isExpanded: true,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                        items: const [
                          DropdownMenuItem(
                            value: "Exhibitor",
                            child: Text("Exhibitor"),
                          ),
                          DropdownMenuItem(
                            value: "VISITOR",
                            child: Text("VISITOR"),
                          ),
                          DropdownMenuItem(
                            value: "ORGANISER",
                            child: Text("ORGANISER"),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            viewModel.changeRole(value);
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),

                  AppTextField(
                    controller: viewModel.emailController,
                    label: "Email",
                    hint: "name@example.com",
                    icon: Icons.email_outlined,
                    errorText: state.emailError,
                  ),

                  SizedBox(height: 16.h),

                  AppTextField(
                    controller: viewModel.passwordController,
                    label: "Password",
                    hint: "Create password",
                    icon: Icons.lock_outline,
                    isPassword: true,
                    isPasswordVisible: state.isPasswordVisible,
                    onTogglePassword: viewModel.togglePasswordVisibility,
                    errorText: state.passwordError,
                  ),

                  SizedBox(height: 28.h),

                  PrimaryButton(
                    title: "Create Account",
                    isLoading: state.isLoading,
                    onTap: state.isLoading
                        ? null
                        : () async {

                      FocusScope.of(context).unfocus();

                      if (!viewModel.validateAllFields(
                          locationState)) {
                        final validationError =
                            ref.read(signUpViewModelProvider).errorMessage;
                        AppToast.error(
                          context,
                          validationError ??
                              "Please fix the highlighted fields",
                        );
                        return;
                      }

                      final userId =
                      await viewModel.signUpUser(
                          locationState);

                      if (!context.mounted) return;

                      if (userId != null) {

                        debugPrint(
                          "Signup Success UserId: $userId",
                        );

                        AppToast.success(
                          context,
                          "Account created! Verify your email to continue.",
                        );

                        context.push(
                          '/email',
                          extra: {
                            "email": viewModel.emailController.text.trim(),
                            "userId": userId,
                          },
                        );

                      } else {

                        final freshError =
                            ref.read(signUpViewModelProvider).errorMessage;
                        AppToast.error(context, freshError ?? "Signup failed");
                      }
                    },
                  ),


                  // PrimaryButton(
                  //   text: state.isLoading
                  //       ? "Creating Account..."
                  //       : "Continue",
                  //   isLoading: state.isLoading,
                  //   onPressed: state.isLoading
                  //       ? null
                  //       : () async {
                  //
                  //     if (viewModel.validateAllFields(locationState)) {
                  //
                  //       final userId =
                  //       await viewModel.signUpUser(locationState); // ✅ correct
                  //
                  //       if (userId != null && context.mounted) {
                  //         context.push(
                  //           '/email',
                  //           extra: {
                  //             "email": viewModel.emailController.text.trim(),
                  //             "userId": userId,
                  //           },
                  //         );
                  //       } else {
                  //         if (state.errorMessage != null && context.mounted) {
                  //           ScaffoldMessenger.of(context).showSnackBar(
                  //             SnackBar(
                  //               content: Text(state.errorMessage!),
                  //               backgroundColor: Colors.red,
                  //             ),
                  //           );
                  //         }
                  //       }
                  //     }
                  //   },
                  // ),
                ],
              ),
            ),

            SizedBox(height: 28.h),

            Center(
              child: GestureDetector(
                onTap: () => context.push('/login'),
                child: Text(
                  "Already have an account? Log In",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: theme.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}








// // ════════════════════════════════════════════════════════════════════════════
// //  SIGNUP SCREEN — NAVY × ANTIQUE GOLD  (fully fixed, no color+decoration conflicts)
// // ════════════════════════════════════════════════════════════════════════════
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/features/auth/model/location_model.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/location_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/signup_viewmodel.dart';
//
// // ── Color palette ────────────────────────────────────────────────────────────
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
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );
//   static const LinearGradient goldGrad = LinearGradient(
//     colors: [Color(0xFFC9A84C), Color(0xFFE8C97A)],
//     begin: Alignment.centerLeft,
//     end: Alignment.centerRight,
//   );
// }
//
// // ── Main Screen ──────────────────────────────────────────────────────────────
// class SignUpScreenNavyGold extends ConsumerWidget {
//   const SignUpScreenNavyGold({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state         = ref.watch(signUpViewModelProvider);
//     final viewModel     = ref.read(signUpViewModelProvider.notifier);
//     final locationState = ref.watch(locationProvider);
//     final locationVM    = ref.read(locationProvider.notifier);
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
//
//                   // ── Top accent band ────────────────────────────────────
//                   _TopBand(),
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 24.w),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 8.h),
//
//                         // ── Header ───────────────────────────────────────
//                         _Header(
//                           title: "Create Account",
//                           subtitle: "Join Onexhib and experience exhibitions globally",
//                           onBack: () => context.pop(),
//                         ),
//
//                         SizedBox(height: 28.h),
//
//                         // ── Form Card ────────────────────────────────────
//                         _FormCard(
//                           child: Column(
//                             children: [
//
//                               _Field(
//                                 controller: viewModel.nameController,
//                                 label: "Full Name",
//                                 hint: "Enter your full name",
//                                 icon: Icons.person_outline_rounded,
//                                 errorText: state.nameError,
//                               ),
//
//                               SizedBox(height: 18.h),
//
//                               _Field(
//                                 controller: viewModel.phoneController,
//                                 label: "Phone Number",
//                                 hint: "Enter phone number",
//                                 icon: Icons.phone_outlined,
//                                 keyboardType: TextInputType.phone,
//                                 errorText: state.phoneError,
//                               ),
//
//                               SizedBox(height: 18.h),
//
//                               // Location label
//                               _SectionLabel(label: "Location"),
//                               SizedBox(height: 12.h),
//
//                               _Dropdown<Country>(
//                                 hint: "Select Country",
//                                 icon: Icons.public_outlined,
//                                 value: locationState.selectedCountry,
//                                 items: locationState.countries
//                                     .map((c) => DropdownMenuItem<Country>(
//                                   value: c,
//                                   child: Text(c.name),
//                                 ))
//                                     .toList(),
//                                 onChanged: (v) {
//                                   if (v != null) locationVM.selectCountry(v);
//                                 },
//                               ),
//
//                               SizedBox(height: 14.h),
//
//                               _Dropdown<StateModel>(
//                                 hint: "Select State",
//                                 icon: Icons.location_city_outlined,
//                                 value: locationState.selectedState,
//                                 items: locationState.states
//                                     .map((s) => DropdownMenuItem<StateModel>(
//                                   value: s,
//                                   child: Text(s.name),
//                                 ))
//                                     .toList(),
//                                 onChanged: (v) {
//                                   if (v != null) locationVM.selectState(v);
//                                 },
//                               ),
//
//                               SizedBox(height: 14.h),
//
//                               _Dropdown<City>(
//                                 hint: "Select City",
//                                 icon: Icons.place_outlined,
//                                 value: locationState.selectedCity,
//                                 items: locationState.cities
//                                     .map((c) => DropdownMenuItem<City>(
//                                   value: c,
//                                   child: Text(c.name),
//                                 ))
//                                     .toList(),
//                                 onChanged: (v) {
//                                   if (v != null) locationVM.selectCity(v);
//                                 },
//                               ),
//
//                               SizedBox(height: 18.h),
//
//                               _Field(
//                                 controller: viewModel.emailController,
//                                 label: "Email Address",
//                                 hint: "name@example.com",
//                                 icon: Icons.email_outlined,
//                                 keyboardType: TextInputType.emailAddress,
//                                 errorText: state.emailError,
//                               ),
//
//                               SizedBox(height: 18.h),
//
//                               _Field(
//                                 controller: viewModel.passwordController,
//                                 label: "Password",
//                                 hint: "Create a strong password",
//                                 icon: Icons.lock_outline_rounded,
//                                 isPassword: true,
//                                 isPasswordVisible: state.isPasswordVisible,
//                                 onTogglePassword: viewModel.togglePasswordVisibility,
//                                 errorText: state.passwordError,
//                               ),
//
//                               SizedBox(height: 28.h),
//
//                               _SubmitButton(
//                                 text: state.isLoading ? "Creating Account..." : "Continue",
//                                 isLoading: state.isLoading,
//                                 onPressed: state.isLoading
//                                     ? null
//                                     : () async {
//                                   if (viewModel.validateAllFields(locationState)) {
//                                     final userId = await viewModel.signUpUser(locationState);
//                                     if (userId != null && context.mounted) {
//                                       context.push('/email', extra: {
//                                         "email": viewModel.emailController.text.trim(),
//                                         "userId": userId,
//                                       });
//                                     } else if (state.errorMessage != null && context.mounted) {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                           content: Text(state.errorMessage!),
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
//
//                         SizedBox(height: 24.h),
//
//                         // ── Login link ─────────────────────────────────────
//                         Center(
//                           child: GestureDetector(
//                             onTap: () => context.push('/login'),
//                             child: RichText(
//                               text: TextSpan(
//                                 children: [
//                                   TextSpan(
//                                     text: "Already have an account? ",
//                                     style: TextStyle(
//                                       fontSize: 13.sp,
//                                       color: _C.textLight,
//                                     ),
//                                   ),
//                                   TextSpan(
//                                     text: "Log In",
//                                     style: TextStyle(
//                                       fontSize: 13.sp,
//                                       color: _C.gold,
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
// // ── Top Band ─────────────────────────────────────────────────────────────────
// // Uses DecoratedBox (no color param) to avoid the conflict entirely
//
// class _TopBand extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // Navy base
//         DecoratedBox(
//           decoration: const BoxDecoration(gradient: _C.navyGrad),
//           child: const SizedBox(width: double.infinity, height: 6),
//         ),
//         // Gold center highlight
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
// // ── Section Label ─────────────────────────────────────────────────────────────
//
// class _SectionLabel extends StatelessWidget {
//   final String label;
//   const _SectionLabel({required this.label});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         // Gold bar — color inside BoxDecoration only, no top-level color param
//         DecoratedBox(
//           decoration: BoxDecoration(
//             color: _C.gold,
//             borderRadius: BorderRadius.circular(2),
//           ),
//           child: const SizedBox(width: 3, height: 14),
//         ),
//         const SizedBox(width: 8),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 13.sp,
//             fontWeight: FontWeight.w600,
//             color: _C.textLight,
//             letterSpacing: 0.5,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Header ───────────────────────────────────────────────────────────────────
//
// class _Header extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final VoidCallback? onBack;
//
//   const _Header({
//     required this.title,
//     required this.subtitle,
//     this.onBack,
//   });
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
//                 width: 40,
//                 height: 40,
//                 child: Icon(
//                   Icons.arrow_back_ios_new_rounded,
//                   size: 16,
//                   color: _C.primary,
//                 ),
//               ),
//             ),
//           ),
//
//         SizedBox(height: 20.h),
//
//         // Gold accent line
//         DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Color(0xFFC9A84C), Color(0xFFE8C97A)],
//             ),
//             borderRadius: BorderRadius.circular(2),
//           ),
//           child: const SizedBox(width: 36, height: 3),
//         ),
//
//         SizedBox(height: 10.h),
//
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 28.sp,
//             fontWeight: FontWeight.w700,
//             color: _C.primary,
//             letterSpacing: -0.3,
//           ),
//         ),
//
//         SizedBox(height: 6.h),
//
//         Text(
//           subtitle,
//           style: TextStyle(
//             fontSize: 13.sp,
//             color: _C.textLight,
//             height: 1.5,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Form Card ────────────────────────────────────────────────────────────────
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
//             blurRadius: 30,
//             offset: const Offset(0, 6),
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
// // ── Dropdown ─────────────────────────────────────────────────────────────────
//
// class _Dropdown<T> extends StatelessWidget {
//   final String hint;
//   final IconData icon;
//   final T? value;
//   final List<DropdownMenuItem<T>> items;
//   final ValueChanged<T?> onChanged;
//
//   const _Dropdown({
//     required this.hint,
//     required this.icon,
//     required this.value,
//     required this.items,
//     required this.onChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return DecoratedBox(
//       decoration: BoxDecoration(
//         color: _C.background,
//         borderRadius: BorderRadius.circular(14.r),
//         border: Border.all(color: _C.border),
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 2.h),
//         child: Row(
//           children: [
//             Icon(icon, size: 20, color: _C.primary),
//             SizedBox(width: 10.w),
//             Expanded(
//               child: DropdownButtonHideUnderline(
//                 child: DropdownButton<T>(
//                   value: value,
//                   isExpanded: true,
//                   hint: Text(
//                     hint,
//                     style: TextStyle(fontSize: 14.sp, color: _C.textMuted),
//                   ),
//                   icon: const Icon(
//                     Icons.keyboard_arrow_down_rounded,
//                     color: _C.primary,
//                   ),
//                   dropdownColor: _C.surface,
//                   items: items,
//                   onChanged: onChanged,
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: _C.dark,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // ── Text Field ───────────────────────────────────────────────────────────────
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
//     required this.controller,
//     required this.label,
//     required this.hint,
//     required this.icon,
//     this.isPassword = false,
//     this.isPasswordVisible = false,
//     this.onTogglePassword,
//     this.keyboardType = TextInputType.text,
//     this.onChanged,
//     this.errorText,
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
//             fontSize: 13.sp,
//             fontWeight: FontWeight.w600,
//             color: _C.dark,
//             letterSpacing: 0.2,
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
//             prefixIcon: Icon(
//               icon,
//               color: hasError ? Colors.red.shade300 : _C.primary,
//               size: 20,
//             ),
//             suffixIcon: isPassword
//                 ? IconButton(
//               icon: Icon(
//                 isPasswordVisible
//                     ? Icons.visibility_outlined
//                     : Icons.visibility_off_outlined,
//                 color: _C.primary,
//                 size: 20,
//               ),
//               onPressed: onTogglePassword,
//             )
//                 : null,
//             filled: true,
//             fillColor: _C.background,
//             contentPadding: EdgeInsets.symmetric(
//               horizontal: 16.w,
//               vertical: 14.h,
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14.r),
//               borderSide: BorderSide(
//                 color: hasError ? Colors.red.shade200 : _C.border,
//                 width: 1.2,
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
// // ── Submit Button ────────────────────────────────────────────────────────────
//
// class _SubmitButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//
//   const _SubmitButton({
//     required this.text,
//     required this.onPressed,
//     this.isLoading = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 54,
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//           gradient: onPressed == null
//               ? LinearGradient(colors: [
//             _C.primary.withOpacity(0.5),
//             _C.secondary.withOpacity(0.5),
//           ])
//               :  _C.navyGrad,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: onPressed != null
//               ? [
//             BoxShadow(
//               color: _C.primary.withOpacity(0.30),
//               blurRadius: 18,
//               offset: const Offset(0, 6),
//             ),
//           ]
//               : [],
//         ),
//         child: ElevatedButton(
//           onPressed: onPressed,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             elevation: 0,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//           ),
//           child: isLoading
//               ? const SizedBox(
//             width: 22,
//             height: 22,
//             child: CircularProgressIndicator(
//               color: Colors.white,
//               strokeWidth: 2.5,
//             ),
//           )
//               : Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 text,
//                 style: TextStyle(
//                   fontSize: 15.sp,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.white,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//               SizedBox(width: 8.w),
//               const Icon(
//                 Icons.arrow_forward_rounded,
//                 color: Colors.white,
//                 size: 18,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }






// // ════════════════════════════════════════════════════════════════════════════
// //  SIGNUP SCREEN — VERSION 2: TEAL × CORAL × IVORY  (fresh light palette)
// //  All widgets self-contained in this single file.
// // ════════════════════════════════════════════════════════════════════════════
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/features/auth/model/location_model.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/location_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/signup_viewmodel.dart';
//
// // Color palette — Teal × Coral × Ivory
// class _CT {
//   static const primary      = Color(0xFF00897B); // Deep Teal
//   static const primaryLight = Color(0xFF4DB6AC); // Soft Teal
//   static const accent       = Color(0xFFFF6B6B); // Coral Rose
//   static const highlight    = Color(0xFFFFCA28); // Warm Amber
//   static const background   = Color(0xFFFAF9F7); // Ivory White
//   static const surface      = Color(0xFFFFFFFF); // Pure White
//   static const surfaceBlue  = Color(0xFFE0F4F1); // Mint Tint
//   static const surfaceAlt   = Color(0xFFF0FBF9); // Pale Mint
//   static const dark         = Color(0xFF1C2B2A); // Forest Dark
//   static const textMid      = Color(0xFF4A6360); // Teal Gray
//   static const textLight    = Color(0xFF8DA5A3); // Muted Teal
//   static const border       = Color(0xFFD5ECEA); // Mint Border
//   static const rule         = Color(0xFFE8F5F3); // Soft Rule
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
// class SignUpScreenTealLight extends ConsumerWidget {
//   const SignUpScreenTealLight({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state         = ref.watch(signUpViewModelProvider);
//     final viewModel     = ref.read(signUpViewModelProvider.notifier);
//     final locationState = ref.watch(locationProvider);
//     final locationVM    = ref.read(locationProvider.notifier);
//
//     return _AuthScaffoldV2(
//       child: CustomScrollView(
//         slivers: [
//           SliverToBoxAdapter(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 // ── Curved Top Strip ────────────────────────────────────
//                 _CurvedTopStrip(),
//
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 22.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       // ── Header ─────────────────────────────────────────
//                       _AuthHeaderV2(
//                         title: "Create Account",
//                         subtitle: "Join Onexhib and discover global exhibitions",
//                         onBack: () => context.pop(),
//                       ),
//
//                       SizedBox(height: 24.h),
//
//                       // ── Step Indicator ─────────────────────────────────
//                       _StepIndicator(),
//
//                       SizedBox(height: 22.h),
//
//                       // ── Form Card ──────────────────────────────────────
//                       _AuthFormContainerV2(
//                         child: Column(
//                           children: [
//
//                             _AppTextFieldV2(
//                               controller: viewModel.nameController,
//                               label: "Full Name",
//                               hint: "Enter your full name",
//                               icon: Icons.person_outline_rounded,
//                               errorText: state.nameError,
//                             ),
//
//                             SizedBox(height: 16.h),
//
//                             _AppTextFieldV2(
//                               controller: viewModel.phoneController,
//                               label: "Phone Number",
//                               hint: "Enter phone number",
//                               icon: Icons.phone_outlined,
//                               keyboardType: TextInputType.phone,
//                               errorText: state.phoneError,
//                             ),
//
//                             SizedBox(height: 20.h),
//
//                             // Location group card
//                             _LocationGroupCard(
//                               locationState: locationState,
//                               locationVM: locationVM,
//                             ),
//
//                             SizedBox(height: 16.h),
//
//                             _AppTextFieldV2(
//                               controller: viewModel.emailController,
//                               label: "Email Address",
//                               hint: "name@example.com",
//                               icon: Icons.alternate_email_rounded,
//                               keyboardType: TextInputType.emailAddress,
//                               errorText: state.emailError,
//                             ),
//
//                             SizedBox(height: 16.h),
//
//                             _AppTextFieldV2(
//                               controller: viewModel.passwordController,
//                               label: "Password",
//                               hint: "Create a strong password",
//                               icon: Icons.lock_outline_rounded,
//                               isPassword: true,
//                               isPasswordVisible: state.isPasswordVisible,
//                               onTogglePassword: viewModel.togglePasswordVisibility,
//                               errorText: state.passwordError,
//                             ),
//
//                             SizedBox(height: 26.h),
//
//                             _PrimaryButtonV2(
//                               text: state.isLoading ? "Creating Account..." : "Continue",
//                               isLoading: state.isLoading,
//                               onPressed: state.isLoading ? null : () async {
//                                 if (viewModel.validateAllFields(locationState)) {
//                                   final userId = await viewModel.signUpUser(locationState);
//                                   if (userId != null && context.mounted) {
//                                     context.push('/email', extra: {
//                                       "email": viewModel.emailController.text.trim(),
//                                       "userId": userId,
//                                     });
//                                   } else if (state.errorMessage != null && context.mounted) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text(state.errorMessage!),
//                                         backgroundColor: _CT.accent,
//                                         behavior: SnackBarBehavior.floating,
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(12),
//                                         ),
//                                       ),
//                                     );
//                                   }
//                                 }
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       SizedBox(height: 22.h),
//
//                       // ── Login Link ──────────────────────────────────────
//                       Center(
//                         child: GestureDetector(
//                           onTap: () => context.push('/login'),
//                           child: RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Already have an account? ",
//                                   style: TextStyle(
//                                     fontSize: 13.sp, color: _CT.textLight,
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: "Log In",
//                                   style: TextStyle(
//                                     fontSize: 13.sp,
//                                     color: _CT.primary,
//                                     fontWeight: FontWeight.w700,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       SizedBox(height: 40.h),
//                     ],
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
// // ── Curved Top Strip ─────────────────────────────────────────────────────────
//
// class _CurvedTopStrip extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 12,
//       child: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: _CT.tealGrad,
//             ),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Container(
//               height: 6,
//               decoration: BoxDecoration(
//                 color: _CT.background,
//                 borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Step Indicator ────────────────────────────────────────────────────────────
//
// class _StepIndicator extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         _Step(number: "1", label: "Details", isActive: true),
//         _StepLine(isActive: true),
//         _Step(number: "2", label: "Verify", isActive: false),
//         _StepLine(isActive: false),
//         _Step(number: "3", label: "Done", isActive: false),
//       ],
//     );
//   }
// }
//
// class _Step extends StatelessWidget {
//   final String number;
//   final String label;
//   final bool isActive;
//   const _Step({required this.number, required this.label, required this.isActive});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           width: 28, height: 28,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             gradient: isActive ?  _CT.tealGrad : null,
//             color: isActive ? null : _CT.border,
//           ),
//           child: Center(
//             child: Text(number, style: TextStyle(
//               fontSize: 12.sp,
//               fontWeight: FontWeight.w700,
//               color: isActive ? Colors.white : _CT.textLight,
//             )),
//           ),
//         ),
//         SizedBox(height: 4.h),
//         Text(label, style: TextStyle(
//           fontSize: 10.sp,
//           fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
//           color: isActive ? _CT.primary : _CT.textLight,
//         )),
//       ],
//     );
//   }
// }
//
// class _StepLine extends StatelessWidget {
//   final bool isActive;
//   const _StepLine({required this.isActive});
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         height: 2,
//         margin: EdgeInsets.only(bottom: 18.h, left: 4.w, right: 4.w),
//         decoration: BoxDecoration(
//           gradient: isActive ?  _CT.tealGrad : null,
//           color: isActive ? null : _CT.border,
//           borderRadius: BorderRadius.circular(2),
//         ),
//       ),
//     );
//   }
// }
//
// // ── Location Group Card ───────────────────────────────────────────────────────
//
// class _LocationGroupCard extends StatelessWidget {
//   final dynamic locationState;
//   final dynamic locationVM;
//   const _LocationGroupCard({required this.locationState, required this.locationVM});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(14.w),
//       decoration: BoxDecoration(
//         color: _CT.surfaceAlt,
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(color: _CT.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 3, height: 14,
//                 decoration: BoxDecoration(
//                   gradient:  _CT.tealGrad,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               SizedBox(width: 8.w),
//               Text("Your Location", style: TextStyle(
//                 fontSize: 12.sp,
//                 fontWeight: FontWeight.w600,
//                 color: _CT.textMid,
//                 letterSpacing: 0.4,
//               )),
//             ],
//           ),
//           SizedBox(height: 12.h),
//
//           _StyledDropdownV2<Country>(
//             hint: "Select Country",
//             icon: Icons.public_outlined,
//             value: locationState.selectedCountry as Country?,
//             items: (locationState.countries as List)
//                 .map<DropdownMenuItem<Country>>((c) => DropdownMenuItem<Country>(
//               value: c as Country,
//               child: Text((c as Country).name),
//             ))
//                 .toList(),
//             onChanged: (v) { if (v != null) locationVM.selectCountry(v); },
//           ),
//
//           SizedBox(height: 10.h),
//
//           Row(
//             children: [
//               Expanded(
//                 child: _StyledDropdownV2<StateModel>(
//                   hint: "State",
//                   icon: Icons.location_city_outlined,
//                   value: locationState.selectedState as StateModel?,
//                   items: (locationState.states as List)
//                       .map<DropdownMenuItem<StateModel>>((s) => DropdownMenuItem<StateModel>(
//                     value: s as StateModel,
//                     child: Text((s as StateModel).name),
//                   ))
//                       .toList(),
//                   onChanged: (v) { if (v != null) locationVM.selectState(v); },
//                 ),
//               ),
//               SizedBox(width: 10.w),
//               Expanded(
//                 child: _StyledDropdownV2<City>(
//                   hint: "City",
//                   icon: Icons.place_outlined,
//                   value: locationState.selectedCity as City?,
//                   items: (locationState.cities as List)
//                       .map<DropdownMenuItem<City>>((c) => DropdownMenuItem<City>(
//                     value: c as City,
//                     child: Text((c as City).name),
//                   ))
//                       .toList(),
//                   onChanged: (v) { if (v != null) locationVM.selectCity(v); },
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Styled Dropdown V2 ────────────────────────────────────────────────────────
//
// class _StyledDropdownV2<T> extends StatelessWidget {
//   final String hint;
//   final IconData icon;
//   final T? value;
//   final List<DropdownMenuItem<T>> items;
//   final ValueChanged<T?> onChanged;
//
//   const _StyledDropdownV2({
//     required this.hint,
//     required this.icon,
//     required this.value,
//     required this.items,
//     required this.onChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 1.h),
//       decoration: BoxDecoration(
//         color: _CT.surface,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: _CT.border, width: 1.2),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: 18, color: _CT.primary),
//           SizedBox(width: 8.w),
//           Expanded(
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<T>(
//                 value: value,
//                 isExpanded: true,
//                 hint: Text(hint, style: TextStyle(
//                   fontSize: 13.sp, color: _CT.textLight,
//                 )),
//                 icon: Icon(Icons.keyboard_arrow_down_rounded,
//                     color: _CT.primaryLight, size: 20),
//                 dropdownColor: _CT.surface,
//                 items: items,
//                 onChanged: onChanged,
//                 style: TextStyle(
//                   fontSize: 13.sp, color: _CT.dark,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Auth Scaffold V2 ──────────────────────────────────────────────────────────
//
// class _AuthScaffoldV2 extends StatelessWidget {
//   final Widget child;
//   const _AuthScaffoldV2({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _CT.background,
//       body: SafeArea(child: child),
//     );
//   }
// }
//
// // ── Auth Header V2 ────────────────────────────────────────────────────────────
//
// class _AuthHeaderV2 extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final VoidCallback? onBack;
//
//   const _AuthHeaderV2({
//     required this.title,
//     required this.subtitle,
//     this.onBack,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (onBack != null)
//           GestureDetector(
//             onTap: onBack,
//             child: Container(
//               width: 40, height: 40,
//               decoration: BoxDecoration(
//                 color: _CT.surfaceBlue,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: _CT.border),
//               ),
//               child: const Icon(Icons.arrow_back_ios_new_rounded,
//                   size: 16, color: _CT.primary),
//             ),
//           ),
//
//         SizedBox(height: 18.h),
//
//         // Teal + coral pill accents
//         Row(
//           children: [
//             Container(
//               width: 28, height: 4,
//               decoration: BoxDecoration(
//                 gradient:  _CT.tealGrad,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             SizedBox(width: 4.w),
//             Container(
//               width: 8, height: 4,
//               decoration: BoxDecoration(
//                 gradient:  _CT.coralGrad,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ],
//         ),
//
//         SizedBox(height: 10.h),
//
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 26.sp,
//             fontWeight: FontWeight.w700,
//             color: _CT.dark,
//             letterSpacing: -0.2,
//           ),
//         ),
//
//         SizedBox(height: 5.h),
//
//         Text(
//           subtitle,
//           style: TextStyle(
//             fontSize: 13.sp,
//             color: _CT.textMid,
//             height: 1.5,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ── Auth Form Container V2 ────────────────────────────────────────────────────
//
// class _AuthFormContainerV2 extends StatelessWidget {
//   final Widget child;
//   const _AuthFormContainerV2({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(20.w),
//       decoration: BoxDecoration(
//         color: _CT.surface,
//         borderRadius: BorderRadius.circular(24.r),
//         boxShadow: [
//           BoxShadow(
//             color: _CT.primary.withOpacity(0.07),
//             blurRadius: 28,
//             offset: const Offset(0, 6),
//           ),
//           BoxShadow(
//             color: _CT.accent.withOpacity(0.04),
//             blurRadius: 12,
//             offset: const Offset(-4, -2),
//           ),
//         ],
//         border: Border.all(color: _CT.border),
//       ),
//       child: child,
//     );
//   }
// }
//
// // ── App Text Field V2 ─────────────────────────────────────────────────────────
//
// class _AppTextFieldV2 extends StatelessWidget {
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
//   const _AppTextFieldV2({
//     required this.controller,
//     required this.label,
//     required this.hint,
//     required this.icon,
//     this.isPassword = false,
//     this.isPasswordVisible = false,
//     this.onTogglePassword,
//     this.keyboardType = TextInputType.text,
//     this.onChanged,
//     this.errorText,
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
//             fontSize: 13.sp,
//             fontWeight: FontWeight.w600,
//             color: _CT.dark,
//           ),
//         ),
//
//         SizedBox(height: 7.h),
//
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
//             contentPadding: EdgeInsets.symmetric(
//                 horizontal: 14.w, vertical: 13.h),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(13.r),
//               borderSide: BorderSide(
//                 color: hasError ? Colors.red.shade200 : _CT.border,
//                 width: 1.2,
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
// // ── Primary Button V2 ─────────────────────────────────────────────────────────
//
// class _PrimaryButtonV2 extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//
//   const _PrimaryButtonV2({
//     required this.text,
//     required this.onPressed,
//     this.isLoading = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 54,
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
//               ? [
//             BoxShadow(
//               color: _CT.primary.withOpacity(0.28),
//               blurRadius: 18,
//               offset: const Offset(0, 6),
//             ),
//           ]
//               : [],
//         ),
//         child: ElevatedButton(
//           onPressed: onPressed,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             elevation: 0,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16)),
//           ),
//           child: isLoading
//               ? const SizedBox(
//             width: 22, height: 22,
//             child: CircularProgressIndicator(
//                 color: Colors.white, strokeWidth: 2.5),
//           )
//               : Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 text,
//                 style: TextStyle(
//                   fontSize: 15.sp,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.white,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//               SizedBox(width: 8.w),
//               const Icon(Icons.arrow_forward_rounded,
//                   color: Colors.white, size: 18),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }