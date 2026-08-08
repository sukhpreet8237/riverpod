import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;

  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onTogglePassword;

  final TextInputType keyboardType;
  final Function(String)? onChanged;
  final String? errorText;

  final int maxLines;
  final bool readOnly;
  final Widget? suffix;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onTogglePassword,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.errorText,
    this.maxLines = 1,
    this.readOnly = false,
    this.suffix,
    this.onTap,
    this.validator,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppThemeColors.textPrimary,
          ),
        ),

        SizedBox(height: 8.h),

        Focus(
          onFocusChange: (value) {
            setState(() {
              isFocused = value;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                if (isFocused)
                  BoxShadow(
                    color: AppThemeColors.gold.withOpacity(.15),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
              ],
            ),
            child: TextFormField(


              readOnly: widget.readOnly,

              maxLines: widget.maxLines,

              validator: widget.validator,

              onTap: widget.onTap,
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText:
              widget.isPassword && !widget.isPasswordVisible,
              onChanged: widget.onChanged,
              cursorColor: AppThemeColors.primary,
              decoration: InputDecoration(
                hintText: widget.hint,
                errorText: widget.errorText,

                filled: true,
                fillColor: Colors.white,

                prefixIcon: Icon(
                  widget.icon,
                  color: isFocused
                      ? AppThemeColors.accent
                      : AppThemeColors.primary,
                ),

                suffixIcon: widget.suffix ??
                    (widget.isPassword
                        ? IconButton(
                      onPressed: widget.onTogglePassword,
                      icon: Icon(
                        widget.isPasswordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    )
                        : null),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: const BorderSide(
                    color: AppThemeColors.border,
                  ),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: const BorderSide(
                    color: AppThemeColors.gold,
                    width: 1.8,
                  ),
                ),

                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: const BorderSide(
                    color: Colors.red,
                  ),
                ),

                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: const BorderSide(
                    color: Colors.red,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class AppTextField extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final String hint;
//   final IconData icon;
//   final bool isPassword;
//   final bool isPasswordVisible;
//   final VoidCallback? onTogglePassword;
//   final TextInputType keyboardType;
//   final Function(String)? onChanged;
//   final String? errorText; // 👈 add this
//
//   const AppTextField({
//     super.key,
//     required this.controller,
//     required this.label,
//     required this.hint,
//     required this.icon,
//     this.isPassword = false,
//     this.isPasswordVisible = false,
//     this.onTogglePassword,
//     this.keyboardType = TextInputType.text,
//     this.onChanged,
//     this.errorText, required Color backgroundColor, required int borderRadius, required EdgeInsets contentPadding, // 👈 add this
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: TextStyle(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.grey[700])),
//         8.verticalSpace,
//         TextField(
//           controller: controller,
//           keyboardType: keyboardType,
//           obscureText: isPassword && !isPasswordVisible,
//           onChanged: onChanged,
//           decoration: InputDecoration(
//             hintText: hint,
//             prefixIcon: Icon(icon, color: Colors.grey[400]),
//             suffixIcon: isPassword
//                 ? IconButton(
//               icon: Icon(
//                 isPasswordVisible
//                     ? Icons.visibility_outlined
//                     : Icons.visibility_off_outlined,
//               ),
//               onPressed: onTogglePassword,
//             )
//                 : null,
//             errorText: errorText, // 👈 show inline error here
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12.r),
//               borderSide: BorderSide.none,
//             ),
//             filled: true,
//             fillColor: Colors.white,
//           ),
//         ),
//         20.verticalSpace,
//       ],
//     );
//   }
// }
