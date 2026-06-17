import 'package:flutter/material.dart';

class UseerHeader extends StatelessWidget {
  const UseerHeader({
    super.key,
    required this.user,
  });

  final dynamic user;

  @override
  Widget build(BuildContext context) {
    final name = user.displayName ?? user.email ?? 'User';

    return Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: Colors.green[50],

        borderRadius: BorderRadius.circular(8),
      ),

      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.green[200],

            child: Text(name.isNotEmpty ? name[0].toUpperCase() : 'U'),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              name,

              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
