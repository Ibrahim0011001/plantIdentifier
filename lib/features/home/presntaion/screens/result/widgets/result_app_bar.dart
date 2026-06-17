import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';


class ResultAppBar extends StatelessWidget implements PreferredSizeWidget {
  final PlantResultModel result;

  const ResultAppBar({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Plant Result'),
      backgroundColor: result.poisonous ? Colors.red[700] : Colors.green[700],
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

