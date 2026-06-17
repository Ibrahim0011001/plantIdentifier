import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';

class ResultAdviceSection extends StatelessWidget {
  final PlantResultModel result;

  const ResultAdviceSection({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: result.poisonous ? Colors.red[50] : Colors.green[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: result.poisonous
              ? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.primary,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon and title
          Row(
            children: [
              Icon(
                result.poisonous ? Icons.warning_amber : Icons.info,
                color: result.poisonous ? Colors.red : Colors.green,
              ),
              const SizedBox(width: 8),
              Text(
                result.poisonous ? "Warning!" : "Note",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: result.poisonous ? Colors.red : Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Advice text
          Text(
            result.advice,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

