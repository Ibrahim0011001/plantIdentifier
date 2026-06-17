import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';

class SavedItem extends StatelessWidget {
  final PlantResultModel plant;
  final VoidCallback? onTap;

  const SavedItem({super.key, required this.plant, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              _buildPlantImage(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plant.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text('Confidence: ${plant.confidence.toStringAsFixed(1)}%', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Chip(
                label: Text(plant.poisonous ? 'Poisonous' : 'Safe', style: const TextStyle(color: Colors.white)),
                backgroundColor: plant.poisonous ? Colors.red : Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlantImage() {
    if (plant.imageUrl.isNotEmpty) {
      return CircleAvatar(radius: 30, backgroundImage: NetworkImage(plant.imageUrl));
    }

    return CircleAvatar(radius: 30, child: Icon(Icons.local_florist, size: 26));
  }
}

