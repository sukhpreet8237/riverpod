// signup_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/signup_repository.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/location_viewmodel.dart';
import '../../../../core/network/api_client.dart';

// class SignUpState {
//   final bool isLoading;
//   final bool isEmailValid;
//   final bool isPasswordVisible;
//   final String? errorMessage;
//
//   const SignUpState({
//     this.isLoading = false,
//     this.isEmailValid = false,
//     this.isPasswordVisible = false,
//     this.errorMessage,
//   });
//
//   SignUpState copyWith({
//     bool? isLoading,
//     bool? isEmailValid,
//     bool? isPasswordVisible,
//     String? errorMessage,
//   }) {
//     return SignUpState(
//       isLoading: isLoading ?? this.isLoading,
//       isEmailValid: isEmailValid ?? this.isEmailValid,
//       isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
//       errorMessage: errorMessage,
//     );
//   }
// }

class SignUpState {
  final bool isLoading;
  final bool isEmailValid;
  final bool isPasswordVisible;
  final String? errorMessage;
  final String? nameError;
  final String? emailError;
  final String? phoneError;
  final String? passwordError;
  final String selectedRole;

  const SignUpState({
    this.isLoading = false,
    this.isEmailValid = false,
    this.isPasswordVisible = false,
    this.errorMessage,
    this.nameError,
    this.emailError,
    this.phoneError,
    this.passwordError,
    this.selectedRole = "Exhibitor",
  });

  SignUpState copyWith({
    bool? isLoading,
    bool? isEmailValid,
    bool? isPasswordVisible,
    String? errorMessage,
    String? nameError,
    String? emailError,
    String? phoneError,
    String? passwordError,
    String? selectedRole,
  }) {
    return SignUpState(
      isLoading: isLoading ?? this.isLoading,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      errorMessage: errorMessage,
      nameError: nameError,
      emailError: emailError,
      phoneError: phoneError,
      passwordError: passwordError,
      selectedRole: selectedRole ?? this.selectedRole,
    );
  }
}


class SignUpViewModel extends StateNotifier<SignUpState> {
  final SignUpRepository repository;
  SignUpViewModel(this.repository) : super(const SignUpState());

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void changeRole(String role) {
    state = state.copyWith(
      selectedRole: role,
    );
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }


  // Future<bool> signUpUser() async {
  //   try {
  //     state = state.copyWith(isLoading: true, errorMessage: null);
  //     await repository.signUp(
  //       name: nameController.text.trim(),
  //       email: emailController.text.trim(),
  //       password: passwordController.text.trim(),
  //       phone: phoneController.text.trim(),
  //     );
  //     state = state.copyWith(isLoading: false);
  //     return true;
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false, errorMessage: e.toString());
  //     return false;
  //   }
  //}


  Future<String?> signUpUser(LocationState locationState) async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);


      debugPrint(
          '''
              ========= SIGNUP =========
              Name: ${nameController.text}
              Email: ${emailController.text}
              Phone: ${phoneController.text}
              Country: ${locationState.selectedCountry?.name}
              State: ${locationState.selectedState?.name}
              City: ${locationState.selectedCity?.name}
              Role: ${state.selectedRole}
              ==========================
          '''
      );


      final userId = await repository.signUp(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        phone: phoneController.text.trim(),
        country: locationState.selectedCountry!.name,
        state: locationState.selectedState!.name,
        city: locationState.selectedCity!.name,
        role: state.selectedRole,
      );
      state = state.copyWith(isLoading: false);
      return userId;

    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return null;
    }
  }


  // Future<void> signUpUser() async {
  //   try {
  //     state = state.copyWith(isLoading: true, errorMessage: null);
  //     await repository.signUp(
  //       name: nameController.text.trim(),
  //       email: emailController.text.trim(),
  //       password: passwordController.text.trim(),
  //       phone: phoneController.text.trim(),
  //     );
  //     state = state.copyWith(isLoading: false);
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false, errorMessage: e.toString());
  //   }
  // }

  // bool validateAllFields() {
  //   if (nameController.text.isEmpty ||
  //       phoneController.text.isEmpty ||
  //       emailController.text.isEmpty ||
  //       passwordController.text.isEmpty) {
  //     state = state.copyWith(errorMessage: "All fields are required");
  //     return false;
  //   }
  //   return true;
  // }

  bool validateAllFields(LocationState locationState) {
    String? nameError, emailError, phoneError, passwordError;

    if (nameController.text.isEmpty) nameError = "Name is required";
    if (phoneController.text.trim().isEmpty) {
      phoneError = "Phone number is required";
    }
    else if (phoneController.text.trim().length < 10) {
      phoneError = "Enter valid phone number";
    }

    if (emailController.text.isEmpty) {
      emailError = "Email is required";
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(emailController.text)) {
      emailError = "Invalid email format";
    }

    if (passwordController.text.trim().isEmpty) {
      passwordError = "Password is required";
    }
    else if (passwordController.text.trim().length < 6) {
      passwordError = "Minimum 6 characters required";
    }

    // ✅ NEW VALIDATION
    if (locationState.selectedCountry == null ||
        locationState.selectedState == null ||
        locationState.selectedCity == null) {
      state = state.copyWith(
        errorMessage: "Please select Country, State & City",
      );
      return false;
    }

    if (nameError != null ||
        emailError != null ||
        phoneError != null ||
        passwordError != null) {
      state = state.copyWith(
        nameError: nameError,
        emailError: emailError,
        phoneError: phoneError,
        passwordError: passwordError,
      );
      return false;
    }

    state = state.copyWith(
      nameError: null,
      emailError: null,
      phoneError: null,
      passwordError: null,
    );

    return true;
  }


  // inside SignUpViewModel class

  void validateEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(email)) {
      state = state.copyWith(isEmailValid: false, errorMessage: "Invalid email format");
    } else {
      state = state.copyWith(isEmailValid: true, errorMessage: null);
    }
  }
}

// Providers
// final apiClientProvider = Provider((ref) => ApiClient());
// final signUpRepositoryProvider = Provider((ref) => SignUpRepository(ref.read(apiClientProvider)));
//
// final signUpViewModelProvider =
// StateNotifierProvider<SignUpViewModel, SignUpState>((ref) {
//   return SignUpViewModel(ref.read(signUpRepositoryProvider));
// });

final apiClientProvider = Provider((ref) => ApiClient());
final signUpRepositoryProvider =
Provider((ref) => SignUpRepository(ref.read(apiClientProvider)));

// 👇 Fixed: using autoDispose ensures controllers reset when leaving the screen
final signUpViewModelProvider =
StateNotifierProvider.autoDispose<SignUpViewModel, SignUpState>((ref) {
  return SignUpViewModel(ref.read(signUpRepositoryProvider));
});
