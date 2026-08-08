import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/become_organiser_Screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';

class OrganiserPermissionDialog extends ConsumerWidget {
  const OrganiserPermissionDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final loginState = ref.watch(loginViewModelProvider);

    final currentRole =
        loginState.user?.role?.toUpperCase() ?? "VISITOR";

    return AlertDialog(

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      title: const Row(
        children: [
          Icon(
            Icons.lock_outline,
            color: Colors.orange,
          ),
          SizedBox(width: 8),
          Text("Permission Required"),
        ],
      ),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          const Text(
            "Only organisers can add exhibitions.",
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [

                const Icon(
                  Icons.person,
                  size: 20,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    "Current Role : $currentRole",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Please change your role to ORGANISER to continue.",
            textAlign: TextAlign.center,
          ),

        ],
      ),

      actions: [

        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Cancel"),
        ),

        ElevatedButton(

          onPressed: () async {

            Navigator.pop(context);

            final selectedRole =
            await showModalBottomSheet<String>(
              context: context,
              isScrollControlled: true,
              builder: (_) =>
              const RoleSelectionBottomSheet(),
            );

            if (!context.mounted) return;

            if (selectedRole == "ORGANISER") {

              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    "Role updated successfully",
                  ),
                ),
              );

              context.push("/add-exhibition");

            }

          },

          child: const Text("Change Role"),
        ),

      ],
    );
  }
}