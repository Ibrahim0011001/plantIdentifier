import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/core/cubit/language_cubit.dart';
import 'package:test123/features/home/presntaion/screens/AccountSetting/account_settings_screen.dart';
import 'package:test123/core/widgets/dark_mode_tile.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  void _showLanguageDialog(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.language),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.flag, color: Colors.green),
              title: const Text("English"),
              onTap: () {
                context.read<LanguageCubit>().changeLanguage('en');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.flag, color: Colors.green),
              title: const Text("العربية"),
              onTap: () {
                context.read<LanguageCubit>().changeLanguage('ar');
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.cancel),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            t.settings,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 30),

          // Dark Mode
          const DarkModeTile(),

          // Account Settings
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.green),
              title: Text(t.accountSettings),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AccountSettingsScreen()),
                );
              },
            ),
          ),
          
          // Language
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.language, color: Colors.green),
              title: Text(t.language),
              trailing: BlocBuilder<LanguageCubit, LanguageState>(
                builder: (context, state) {
                  final isArabic = state.locale.languageCode == 'ar';
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(isArabic ? t.arabic : t.english),
                      const Icon(Icons.arrow_drop_down, color: Colors.grey),
                    ],
                  );
                },
              ),
              onTap: () => _showLanguageDialog(context),
            ),
          ),

          // Help & Support
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.help_outline, color: Colors.green),
              title: const Text("Help & Support"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                _showHelpDialog(context);
              },
            ),
          ),

          // About
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.green),
              title: Text(t.about),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                _showAboutDialog(context, t);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Help & Support"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.support_agent, size: 50, color: Colors.green),
            const SizedBox(height: 16),
            Text(
              "How can we help you?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green[700],
              ),
            ),
            const SizedBox(height: 16),
            const Text("• For technical support, please contact us at:"),
            const SizedBox(height: 8),
            const Text("support@plantapp.com", style: TextStyle(color: Colors.green)),
            const SizedBox(height: 16),
            const Text("• Check our FAQ section for common questions"),
            const SizedBox(height: 8),
            const Text("• Report bugs or suggest features via email"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.cancel),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context, AppLocalizations t) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.about),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.eco, size: 60, color: Colors.green),
            const SizedBox(height: 16),
            Text(
              t.appTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("Version 1.0.0"),
            const SizedBox(height: 8),
            const Text("A community for plant lovers to share and learn about plants.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.cancel),
          ),
        ],
      ),
    );
  }
}