import 'package:flutter/material.dart';

class SavedFilter extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const SavedFilter({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Filter by',
          prefixIcon: Icon(Icons.filter_list),
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          filled: true,
        ),
        items: const [
          DropdownMenuItem(value: 'all', child: Text('All Plants')),
          DropdownMenuItem(value: 'poisonous', child: Text('Poisonous Plants')),
          DropdownMenuItem(value: 'safe', child: Text('Safe Plants')),
        ],
        onChanged: onChanged,
      ),
    );
  }
}
