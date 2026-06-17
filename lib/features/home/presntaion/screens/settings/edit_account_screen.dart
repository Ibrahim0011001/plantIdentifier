import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/presntaion/screens/settings/widgets/edit_account_form.dart';

class EditAccountScreen extends StatefulWidget {
  const EditAccountScreen({super.key});

  @override
  State<EditAccountScreen> createState() => _EditAccountScreenState();
}

class _EditAccountScreenState extends State<EditAccountScreen> {
  final _formKey = GlobalKey<EditAccountFormState>();

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xff7fbf73); 

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Account',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: EditAccountForm(key: _formKey),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 30), 
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState?.validateForm() ?? false) {
                final updates = _formKey.currentState!.getUpdates();
                final success = await _formKey.currentState!.saveChanges(
                  updates,
                );

                if (success && mounted) {
                  // ignore: use_build_context_synchronously
                  Navigator.of(context).pop();
                }
              }
            },
            style: ElevatedButton.styleFrom(
            backgroundColor: primaryGreen,
              foregroundColor: Colors.white,
              minimumSize: const Size(
                double.infinity,
                56,
              ),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Save Changes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}



