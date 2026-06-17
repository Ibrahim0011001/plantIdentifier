// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:plantidentifier/core/routing/app_routing.dart';
import 'package:plantidentifier/features/home/presntaion/screens/settings/edit_account_screen.dart';
import 'package:plantidentifier/features/home/presntaion/screens/settings/widgets/account_info_card.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_cubit.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    final user = authCubit.getCurrentUser();

    // الألوان الموحدة للتطبيق
    const primaryGreen = Color(0xff7fbf73);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Account Settings",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body:
          user == null
              ? const Center(child: Text("No user found"))
              : ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                children: [
                  _buildAvatar(user.displayName, primaryGreen),
                  const SizedBox(height: 15),
                  Center(
                    child: Text(
                      user.displayName ?? "User",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Padding(
                    padding: EdgeInsets.only(left: 5, bottom: 10),
                    child: Text(
                      "Profile Details",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),

                  // بطاقات المعلومات بتنسيق أنظف
                  AccountInfoCard(
                    icon: Icons.person_outline_rounded,
                    title: "Name",
                    subtitle: user.displayName ?? "Not set",
                  ),
                  const SizedBox(height: 12),

                  AccountInfoCard(
                    icon: Icons.email_outlined,
                    title: "Email",
                    subtitle: user.email,
                  ),

                  const SizedBox(height: 40),

                  // زر التعديل (تصميم ممتلئ)
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EditAccountScreen(),
                        ),
                      ).then((_) => authCubit.refreshUser());
                    },
                    //  icon: const Icon(Icons.edit_note_rounded, color: Colors.white),
                    label: const Text("Edit Account"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 56),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // زر تسجيل الخروج (تصميم مفرغ وأنيق)
                  TextButton.icon(
                    onPressed: () => _showLogoutDialog(context),
                    //    icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                    label: const Text("Logout"),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: Colors.redAccent.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
    );
  }

  Widget _buildAvatar(String? displayName, Color color) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: CircleAvatar(
          radius: 55,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: 50,
            backgroundColor: color,
            child:
                displayName != null && displayName.isNotEmpty
                    ? Text(
                      displayName[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 40,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                    : const Icon(Icons.person, size: 60, color: Colors.white),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Row(
              children: [
                Icon(Icons.logout, color: Colors.redAccent),
                SizedBox(width: 10),
                Text("Logout"),
              ],
            ),
            content: const Text(
              "Are you sure you want to logout? We'll miss you and your plants!",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Stay Here",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  await context.read<AuthCubit>().logout();
                  if (context.mounted) {
                    GoRouter.of(context).pushReplacement(AppRoutes.loginesceen);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text("Logout"),
              ),
            ],
          ),
    );
  }
}

