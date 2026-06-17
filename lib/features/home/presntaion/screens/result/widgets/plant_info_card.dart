import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';

class PlantInfoCard extends StatelessWidget {
  final PlantResultModel result;
  
  const PlantInfoCard({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [  
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: result.poisonous ? Colors.red[100] : Colors.green[100],
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    result.poisonous ? Icons.warning : Icons.check_circle,
                    size: 20,
                    color: result.poisonous ? Colors.red[800] : Colors.green[800],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    result.plantStatus,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: result.poisonous ? Colors.red[800] : Colors.green[800],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // نسب التحليل
            _buildInfoRow(
              label:  'Confidence',
              value: "${result.confidence}%",
              color: Colors.blue,
            ),
            
            const Divider(height: 24),
            
            _buildInfoRow(
              label: "Toxicity",
              value: "${result.toxicPercent}%",
              color: result.poisonous ? Colors.red : Colors.orange,
              isWarning: result.poisonous,
            ),
            
            
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required String label,
    required String value,
    required Color color,
    bool isWarning = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              isWarning ? Icons.warning_amber : Icons.analytics,
              size: 20,
              color: color,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
