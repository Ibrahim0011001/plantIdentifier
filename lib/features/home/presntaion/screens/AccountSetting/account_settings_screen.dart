// lib/features/home/presntaion/screens/account_settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/home/presntaion/screens/AccountSetting/edit_account_screen.dart';
import 'package:test123/features/home/presntaion/screens/AccountSetting/widgets/account_info_card.dart';
import 'package:test123/features/auth/presentaion/cubit/auth_cubit.dart';


class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    final user = authCubit.getCurrentUser();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Account Settings"),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: user == null
          ? const Center(child: Text("No user found"))
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildAvatar(user.displayName),
                const SizedBox(height: 20),
                
                // Account Info Cards
                AccountInfoCard(
                  icon: Icons.person,
                  title: "Name",
                  subtitle: user.displayName ?? "Not set",
                ),
                const SizedBox(height: 12),
                
                AccountInfoCard(
                  icon: Icons.email,
                  title: "Email",
                subtitle:   user.email //?? "Not set",
                ),
              //  const SizedBox(height: 12),
                
             /*   AccountInfoCard(
                  icon: Icons.calendar_today,
                  title: "Member Since",
                 subtitle: _formatDate(user.createdAt as DateTime? ),
                ),*/
                
                const SizedBox(height: 30),
                
                // Edit Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const EditAccountScreen()),
                    ).then((_) => authCubit.refreshUser());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Edit Account",style: TextStyle(color: Colors.white,fontSize: 20),),
                ),
                
                const SizedBox(height: 16),
                
                // Logout Button
                OutlinedButton(
                  onPressed: () => _showLogoutDialog(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Logout"),
                ),
              ],
            ),
    );
  }

  Widget _buildAvatar(String? displayName) {
    return Center(
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.green[300],
        child: displayName != null && displayName.isNotEmpty
            ? Text(
                displayName[0].toUpperCase(),
                style: const TextStyle(fontSize: 40, color: Colors.white),
              )
            : const Icon(Icons.person, size: 60, color: Colors.white),
      ),
    );
  }

 /* String _formatDate(DateTime? date) {
    if (date == null) return "Unknown";
    return "${date.day}/${date.month}/${date.year}";
  } */

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await context.read<AuthCubit>().logout();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}