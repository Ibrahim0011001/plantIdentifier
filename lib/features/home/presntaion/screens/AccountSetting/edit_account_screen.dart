// lib/features/home/presntaion/screens/edit_account_screen.dart
import 'package:flutter/material.dart';
import 'package:test123/features/home/presntaion/screens/AccountSetting/widgets/edit_account_form.dart';

class EditAccountScreen extends StatefulWidget {
  const EditAccountScreen({super.key});

  @override
  State<EditAccountScreen> createState() => _EditAccountScreenState();
}

class _EditAccountScreenState extends State<EditAccountScreen> {
  final _formKey = GlobalKey<EditAccountFormState>();

  Future<void> _saveChanges() async {
    if (_formKey.currentState!.validateForm()) {
      final updates = _formKey.currentState!.getUpdates();
      final success = await _formKey.currentState!.saveChanges(updates);
      
      if (success && mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Edit Account'),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: EditAccountForm(key: _formKey),
      bottomNavigationBar: _buildSaveButton(theme),
    );
  }

  Widget _buildSaveButton(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(color: Colors.grey[300]!, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: _saveChanges,
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryColor,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Save Changes', style: TextStyle(color: Colors.white,   fontSize: 18)),
        ),
      ),
    );
  }
}