// lib/features/home/presntaion/widgets/account_info_card.dart
import 'package:flutter/material.dart';

class AccountInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
   final String subtitle;

  const AccountInfoCard({super.key, required this.icon, required this.title, required this.subtitle});


   
  @override
  Widget build(BuildContext context) {
  //  final theme = Theme.of(context);
    
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
       subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}