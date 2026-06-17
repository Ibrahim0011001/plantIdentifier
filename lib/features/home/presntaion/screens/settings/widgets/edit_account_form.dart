import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plantidentifier/core/core.dart';
import 'package:plantidentifier/features/home/presntaion/screens/settings/widgets/custom_text_field.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_cubit.dart';

class EditAccountForm extends StatefulWidget {
  const EditAccountForm({super.key});

  @override
  EditAccountFormState createState() => EditAccountFormState();
}

class EditAccountFormState extends State<EditAccountForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _birthYearController = TextEditingController();
  final _emergencyController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // --- Logic Methods (Keep Separated) ---

  void _loadUserData() {
    final user = context.read<AuthCubit>().getCurrentUser();
    _nameController.text = user?.displayName ?? '';
    _emailController.text = user?.email ?? '';
    _birthYearController.text = user?.birthYear ?? '';
    _emergencyController.text = user?.emergencycontact ?? '';
  }

  bool validateForm() {
    if (_nameController.text.trim().isEmpty) {
      showErrorSnackBar(context, 'Name cannot be empty');
      return false;
    }
    return true;
  }

  Map<String, String> getUpdates() {
    return {
      'displayName': _nameController.text.trim(),
      'birthYear': _birthYearController.text.trim(),
      'emergencycontact': _emergencyController.text.trim(),
    };
  }

  Future<bool> saveChanges(Map<String, String> updates) async {
    setState(() => _isLoading = true);
    try {
      await context.read<AuthCubit>().updateUserProfile(updates);
      showSuccessSnackBar(context, 'Profile updated successfully!');
      return true;
    } catch (e) {
      showErrorSnackBar(context, 'Error: $e');
      return false;
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // --- UI Build Method ---

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      children: [
        // أضفت Header بسيط يعطي شكل احترافي للملف الشخصي
        Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.primaryGreen.withOpacity(0.1),
            child: const Icon(
              Icons.account_circle,
              size: 80,
              color: AppColors.primaryGreen,
            ),
          ),
        ),
        const SizedBox(height: 30),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: Colors.grey.withOpacity(0.2)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                CustomTextField(
                  controller: _nameController,
                  label: 'Full Name',
                  icon: Icons.person_outline,
                  enabled: !_isLoading,
                ),
                const Divider(height: 20),
                CustomTextField(
                  controller: _emailController,
                  label: 'Email',
                  icon: Icons.email_outlined,
                  enabled: false, // مغلق دائماً
                ),
                const Divider(height: 20),
                CustomTextField(
                  controller: _birthYearController,
                  label: 'Birth Year',
                  icon: Icons.calendar_today_outlined,
                  keyboardType: TextInputType.number,
                  enabled: !_isLoading,
                ),
                const Divider(height: 20),
                CustomTextField(
                  controller: _emergencyController,
                  label: 'Emergency Phone',
                  icon: Icons.emergency_outlined,
                  keyboardType: TextInputType.number,

                  enabled: !_isLoading,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 25),

        const SizedBox(height: 30),
        if (_isLoading)
          const Center(
            child: CircularProgressIndicator(color: AppColors.primaryGreen),
          )
        else
          const SizedBox.shrink(),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _birthYearController.dispose();
    _emergencyController.dispose();
    super.dispose();
  }
}

