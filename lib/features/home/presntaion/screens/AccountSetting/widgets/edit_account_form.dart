// lib/features/home/presntaion/widgets/edit_account_form.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/home/presntaion/screens/AccountSetting/widgets/custom_text_field.dart';
import 'package:test123/features/home/presntaion/screens/AccountSetting/widgets/section_title.dart';
import 'package:test123/features/auth/presentaion/cubit/auth_cubit.dart';


class EditAccountForm extends StatefulWidget {
  const EditAccountForm({super.key});

  @override
  EditAccountFormState createState() => EditAccountFormState();
}

class EditAccountFormState extends State<EditAccountForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _birthYearController = TextEditingController();
  final _emergency1Controller = TextEditingController();
  final _emergency2Controller = TextEditingController();
  
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final user = context.read<AuthCubit>().getCurrentUser();
    
    _nameController.text = user?.displayName ?? '';
    _emailController.text = user?.email ?? '';
    _birthYearController.text = user?.birthYear ??'';
    _emergency1Controller.text = user?.emergencyContact ?? '';
  //  _emergency2Controller.text = user?.emergencyContact2 ?? '';
  }

  bool validateForm() {
    if (_nameController.text.trim().isEmpty) {
      _showSnackBar('Name cannot be empty', Colors.red);
      return false;
    }
    return true;
  }

  Map<String, String> getUpdates() {
   // final user = context.read<AuthCubit>().getCurrentUser();
    
    return {
      'displayName': _nameController.text.trim(),
      'birthYear': _birthYearController.text.trim(),
      'emergencyContact': _emergency1Controller.text.trim(),
   //   'emergencyContact2': _emergency2Controller.text.trim(),
    };
  }

  Future<bool> saveChanges(Map<String, String> updates) async {
    setState(() => _isLoading = true);

    try {
      await context.read<AuthCubit>().updateUserProfile(updates);
      _showSnackBar('Profile updated successfully!', Colors.green);
      return true;
    } catch (e) {
      _showSnackBar('Error: $e', Colors.red);
      return false;
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionTitle('Personal Information'),
        CustomTextField(
          controller: _nameController,
          label: 'Name',
          icon: Icons.person,
          enabled: !_isLoading,
        ),
        CustomTextField(
          controller: _emailController,
          label: 'Email',
          icon: Icons.email,
          enabled: false,
        ),
        CustomTextField(
          controller: _birthYearController,
          label: 'Birth Year',
          icon: Icons.calendar_today,
          keyboardType: TextInputType.number,
          enabled: !_isLoading,
        ),
        
        const SizedBox(height: 20),
        
        const SectionTitle('Emergency Contacts'),
        CustomTextField(
          controller: _emergency1Controller,
          label: 'Contact  ',
          icon: Icons.emergency,
          enabled: !_isLoading,
        ),
     /*   CustomTextField(
          controller: _emergency2Controller,
          label: 'Contact 2 (Phone or Email)',
          icon: Icons.emergency,
          enabled: !_isLoading,
        ),*/
        
        if (_isLoading) ...[
          const SizedBox(height: 20),
          const Center(child: CircularProgressIndicator()),
        ],
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _birthYearController.dispose();
    _emergency1Controller.dispose();
    _emergency2Controller.dispose();
    super.dispose();
  }
}