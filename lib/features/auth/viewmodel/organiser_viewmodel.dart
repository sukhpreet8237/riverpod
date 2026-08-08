import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/organiser_repository.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/save_login_data.dart';

import 'login_viewmodel.dart';

class OrganiserState {
  final bool isLoading;
  final String? error;

  const OrganiserState({
    this.isLoading = false,
    this.error,
  });

  OrganiserState copyWith({
    bool? isLoading,
    String? error,
  }) {
    return OrganiserState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}



class OrganiserViewModel extends StateNotifier<OrganiserState> {
  final OrganiserRepository repository;

  final Ref ref;

  OrganiserViewModel(
      this.repository,
      this.ref,
      ) : super(const OrganiserState());

  Future<bool> updateRole(String role) async {
    try {
      print("===== UPDATE ROLE =====");
      print("Selected Role: $role");

      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      final loginState = ref.read(loginViewModelProvider);
      final user = loginState.user;

      print("User ID: ${user?.id}");
      print("Current Role: ${user?.role}");

      if (user == null || user.id == null) {
        throw Exception("User not found");
      }

      final response = await repository.updateRole(
        userId: user.id!,
        role: role,
      );

      print("API Success: ${response.success}");
      print("API Message: ${response.message}");
      print("Returned Role: ${response.role}");

      if (!response.success) {
        throw Exception(response.message);
      }

      final updatedUser = user.copyWith(
        role: response.role,
      );

      print("Updating Login State...");

      ref.read(loginViewModelProvider.notifier).updateUser(updatedUser);

      await SessionManager.saveUser(updatedUser);

      print("Role Updated Successfully");

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e, stack) {
      print("Update Role Error: $e");
      print(stack);

      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );

      return false;
    }
  }}


final organiserViewModelProvider =
StateNotifierProvider<OrganiserViewModel, OrganiserState>(
      (ref) => OrganiserViewModel(
    ref.read(organiserRepositoryProvider),
    ref,
  ),
);