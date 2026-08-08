import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/organiser_viewmodel.dart';

class RoleSelectionBottomSheet extends ConsumerStatefulWidget {
  const RoleSelectionBottomSheet({super.key});

  @override
  ConsumerState<RoleSelectionBottomSheet> createState() => _RoleSelectionBottomSheetState();
}

class _RoleSelectionBottomSheetState extends ConsumerState<RoleSelectionBottomSheet> {

  // static const List<String> allRoles = [
  //   "VISITOR",
  //   "Exhibitor",
  //   "ORGANISER",
  // ];

  late String selectedRole;

  @override
  void initState() {
    super.initState();

    final currentRole = ref.read(loginViewModelProvider).user?.role?.toUpperCase() ?? "VISITOR";

    if (currentRole == "VISITOR") {
      selectedRole = "Exhibitor";
    } else if (currentRole == "EXHIBITOR") {
      selectedRole = "ORGANISER";
    } else {
      selectedRole = "VISITOR";
    }
  }

  @override
  Widget build(BuildContext context) {

    final organiserState = ref.watch(organiserViewModelProvider);

    final loginState = ref.watch(loginViewModelProvider);

    final theme = context.appTheme;

    final currentRole = loginState.user?.role?.toUpperCase() ?? "VISITOR";

   // List<String> availableRoles;

    final availableRoles = [
      "VISITOR",
      "Exhibitor",
      "ORGANISER",
    ];

    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              width: 60,
              height: 5,
              decoration: BoxDecoration(
                color: theme.border,
                borderRadius: BorderRadius.circular(30),
              ),
            ),

            const SizedBox(height: 24),

            CircleAvatar(
              radius: 36,
              backgroundColor:
              theme.primary.withOpacity(.08),
              child: Icon(
                Icons.manage_accounts,
                size: 34,
                color: theme.primaryAccent,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              "Change Role",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: theme.textMain,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Select the role you want to use.",
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.textSecondary),
            ),

            const SizedBox(height: 25),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: availableRoles.length,
              itemBuilder: (context, index) {

                final role = availableRoles[index];

                return RadioListTile<String>(
                  value: role,
                  groupValue: selectedRole,

                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          role.substring(0, 1) + role.substring(1).toLowerCase(),
                          style: TextStyle(
                            color: role.toUpperCase() == currentRole
                                ? theme.textSecondary
                                : theme.textMain,
                            fontWeight: role.toUpperCase() == currentRole
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),

                      if (role.toUpperCase() == currentRole)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.sage.withOpacity(.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Current",
                            style: TextStyle(
                              fontSize: 11,
                              color: theme.sage,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),

                  onChanged: role.toUpperCase() == currentRole ? null : (value) {
                    setState(() {
                      selectedRole = value!;
                    });
                  },
                );
              },
            ),


            // RadioListTile<String>(
            //   value: "VISITOR",
            //   groupValue: selectedRole,
            //   title: const Text("Visitor"),
            //   onChanged: (value) {
            //     setState(() {
            //       selectedRole = value!;
            //     });
            //   },
            // ),
            //
            // RadioListTile<String>(
            //   value: "EXHIBITOR",
            //   groupValue: selectedRole,
            //   title: const Text("Exhibitor"),
            //   onChanged: (value) {
            //     setState(() {
            //       selectedRole = value!;
            //     });
            //   },
            // ),
            //
            // RadioListTile<String>(
            //   value: "ORGANISER",
            //   groupValue: selectedRole,
            //   title: const Text("Organiser"),
            //   onChanged: (value) {
            //     setState(() {
            //       selectedRole = value!;
            //     });
            //   },
            // ),

            const SizedBox(height: 25),

            Row(
              children: [

                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton(

                    onPressed: organiserState.isLoading ? null : () async {

                      final success = await ref.read(organiserViewModelProvider.notifier,).updateRole(selectedRole);

                      print("Button Success: $success");
                      if (!mounted) return;

                      if (success) {

                        Navigator.pop(context, selectedRole,);

                      } else {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              ref.read(organiserViewModelProvider,).error ?? "Unable to update role",
                            ),
                          ),
                        );

                      }

                    },

                    child: organiserState.isLoading ?
                    const SizedBox(
                      width: 20, height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ) : const Text("Update Role"),
                  ),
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