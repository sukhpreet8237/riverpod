import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/app_toast.dart';
import 'package:riverpod_sm_practise/core/widgets/profile_widgets.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';

const _dangerColor = Color(0xFFD94F4F);

/// Confirms the user's current password, then permanently deletes their
/// account via [LoginViewModel.deleteAccount]. Content they created
/// (exhibitions/companies/products) is left in place — only their login
/// account is removed.
class DeleteAccountSheet extends ConsumerStatefulWidget {
  const DeleteAccountSheet({super.key});

  @override
  ConsumerState<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends ConsumerState<DeleteAccountSheet> {
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;
  String? _passwordError;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleDelete() async {
    if (_passwordController.text.isEmpty) {
      setState(() => _passwordError = 'Enter your password to confirm');
      return;
    }
    setState(() => _passwordError = null);

    final viewModel = ref.read(loginViewModelProvider.notifier);
    final success = await viewModel.deleteAccount(password: _passwordController.text);

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      if (context.mounted) {
        context.go('/login');
        AppToast.success(context, 'Your account has been deleted');
      }
    } else {
      final latest = ref.read(loginViewModelProvider);
      setState(() => _passwordError = latest.errorMessage ?? 'Incorrect password');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final isDeleting = ref.watch(loginViewModelProvider.select((s) => s.isDeletingAccount));

    return ProfileSheetBase(
      title: 'Delete Account',
      subtitle: 'This action cannot be undone',
      icon: Icons.delete_forever_rounded,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: _dangerColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: _dangerColor.withOpacity(0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.warning_amber_rounded, color: _dangerColor, size: 18.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    'This permanently deletes your login account. Exhibitions, '
                    'companies, and products you\'ve added will not be removed.',
                    style: TextStyle(fontSize: 12.sp, color: theme.textSecondary, height: 1.4),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          SheetTextField(
            controller: _passwordController,
            label: 'Current Password',
            hint: 'Enter your password to confirm',
            icon: Icons.lock_outline_rounded,
            isPassword: true,
            isPasswordVisible: _passwordVisible,
            onTogglePassword: () => setState(() => _passwordVisible = !_passwordVisible),
            errorText: _passwordError,
          ),

          SizedBox(height: 28.h),

          GestureDetector(
            onTap: isDeleting ? null : _handleDelete,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              height: 52.h,
              decoration: BoxDecoration(
                color: isDeleting ? _dangerColor.withOpacity(0.5) : _dangerColor,
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: isDeleting
                    ? []
                    : [
                        BoxShadow(
                          color: _dangerColor.withOpacity(0.30),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
              ),
              child: Center(
                child: isDeleting
                    ? SizedBox(
                        width: 22.w,
                        height: 22.w,
                        child: const CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(
                        'Delete My Account',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
              ),
            ),
          ),

          SizedBox(height: 12.h),

          Center(
            child: TextButton(
              onPressed: isDeleting ? null : () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: theme.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
