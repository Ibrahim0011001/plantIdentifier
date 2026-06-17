import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plantidentifier/core/cubit/theme_cubit.dart';

class DarkModeTile extends StatelessWidget {
  const DarkModeTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: BlocBuilder<ThemeCubit,bool>(
        builder: (context, isDark) {
          return ListTile(
            leading: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: Colors.green,
            ),
            title:isDark?  Text("Dark Mode"):Text('Light Mode'),
            trailing: Switch(
              value: isDark,
              onChanged: (val) {
             context.read<ThemeCubit>().toggleTheme();
              },
            ),
          );
        },
      ),
    );
  }
}
