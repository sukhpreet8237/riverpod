// ============================================================
//  update_profile_sheet.dart
//  Path: lib/core/widgets/update_profile_sheet.dart
//
//  BUGS FIXED:
//  1. Error from ViewModel was never shown to the user
//  2. Used Consumer to watch state so error banner appears reactively
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/profile_widgets.dart';
import 'package:riverpod_sm_practise/features/auth/model/user_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/profile_viewmodel.dart';
import 'app_toast.dart';

class UpdateProfileSheet extends ConsumerStatefulWidget {
  final UserModel user;
  final ProfileViewModel viewModel;

  const UpdateProfileSheet({
    super.key,
    required this.user,
    required this.viewModel,
  });

  @override
  ConsumerState<UpdateProfileSheet> createState() => _UpdateProfileSheetState();
}

class _UpdateProfileSheetState extends ConsumerState<UpdateProfileSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;

  String? _nameError;
  String? _emailError;
  String? _phoneError;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl  = TextEditingController(text: widget.user.name);
    _emailCtrl = TextEditingController(text: widget.user.email);
    _phoneCtrl = TextEditingController(text: widget.user.mobile ?? '');
    print('[UpdateProfileSheet] initState — prefilled: ${widget.user.name} / ${widget.user.email}');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  bool _validate() {
    setState(() {
      _nameError = _nameCtrl.text.trim().isEmpty ? 'Name is required' : null;

      final email = _emailCtrl.text.trim();
      if (email.isEmpty) {
        _emailError = 'Email is required';
      } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
        _emailError = 'Invalid email format';
      } else {
        _emailError = null;
      }

      // Phone stays optional — only validate the format if something was entered.
      final phone = _phoneCtrl.text.trim();
      if (phone.isEmpty) {
        _phoneError = null;
      } else if (!RegExp(r'^[0-9+\-\s]{10,15}$').hasMatch(phone)) {
        _phoneError = 'Enter a valid phone number';
      } else {
        _phoneError = null;
      }
    });
    return _nameError == null && _emailError == null && _phoneError == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    print('[UpdateProfileSheet] _submit() called');
    setState(() => _isLoading = true);

    // Grab the messenger (and any theme colors) BEFORE the async gap —
    // `mounted` alone doesn't protect a post-await `ScaffoldMessenger.of(context)`
    // lookup, since the sheet's element can be deactivated (e.g. dismissed
    // while the request is in flight) while `mounted` still reads true.
    final messenger = ScaffoldMessenger.of(context);
    final savedColor = context.appTheme.sage;

    final success = await widget.viewModel.updateProfile(
      name:  _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
    );

    print('[UpdateProfileSheet] _submit() result → success=$success');
    setState(() => _isLoading = false);

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      AppToast.showRaw(messenger, 'Profile updated successfully', savedColor, Icons.check_circle_rounded);
    } else {
      // ✅ FIX: Show error snackbar when API fails
      final errMsg = widget.viewModel.state.profileError ?? 'Update failed. Please try again.';
      AppToast.showRaw(messenger, errMsg, AppToast.errorColor, Icons.error_outline_rounded);
    }
  }

  @override
  Widget build(BuildContext context) => ProfileSheetBase(
    title:    'Update Profile',
    subtitle: 'Edit your personal information',
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SheetTextField(
          controller: _nameCtrl,
          label:      'Full Name',
          hint:       'Enter your full name',
          icon:       Icons.person_outline_rounded,
          errorText:  _nameError,
        ),

        SizedBox(height: 16.h),

        SheetTextField(
          controller:   _emailCtrl,
          label:        'Email Address',
          hint:         'name@example.com',
          icon:         Icons.email_outlined,
          errorText:    _emailError,
          keyboardType: TextInputType.emailAddress,
        ),

        SizedBox(height: 16.h),

        SheetTextField(
          controller:   _phoneCtrl,
          label:        'Phone Number (optional)',
          hint:         'Enter phone number',
          icon:         Icons.phone_outlined,
          errorText:    _phoneError,
          keyboardType: TextInputType.phone,
        ),

        SizedBox(height: 28.h),

        ProfileGoldButton(
          text:      'Save Changes',
          isLoading: _isLoading,
          onPressed: _submit,
        ),
      ],
    ),
  );
}