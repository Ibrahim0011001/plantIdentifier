import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';

class ResultActionButtons extends StatelessWidget {
  final PlantResultModel result;
  final bool isSaved;
  final bool isSaving;
  final VoidCallback onSave;
  final VoidCallback onEmergencyCall;

  const ResultActionButtons({
    super.key,
    required this.result,
    required this.isSaved,
    required this.isSaving,
    required this.onSave,
    required this.onEmergencyCall,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (!isSaved)
          ElevatedButton.icon(
            onPressed: isSaving ? null : onSave,
            icon: isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save),
            label: Text(isSaving ? "Saving..." : "Save Plant"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              minimumSize: const Size(double.infinity, 50),
            ),
          ),

        if (!isSaved) const SizedBox(height: 12),

        if (result.poisonous)
          ElevatedButton.icon(
            onPressed: onEmergencyCall,
            icon: const Icon(
              Icons.emergency,
              color: Colors.white,
            ),
            label: const Text("Call Emergency Contact"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              minimumSize: const Size(double.infinity, 50),
            ),
          ),

        const SizedBox(height: 20),
      ],
    );
  }
}

