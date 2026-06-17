import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';
import 'package:plantidentifier/features/home/presntaion/screens/Saved/saved_widgets/saved_item.dart';

class SavedList extends StatelessWidget {
  final String userId;
  final String filter;
  final ValueChanged<PlantResultModel>? onItemTap;

  const SavedList({super.key, required this.userId, required this.filter, this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('plants')
          .where('userId', isEqualTo: userId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No saved plants found'));
        }

        final docs = snapshot.data!.docs;
        final plants = docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          data['id'] = doc.id;
          return PlantResultModel.fromMap(data);
        }).toList();

        plants.sort((a, b) => b.confidence.compareTo(a.confidence));

        final filtered = plants.where((plant) {
          switch (filter) {
            case 'poisonous':
              return plant.poisonous == true;
            case 'safe':
              return plant.poisonous == false;
            case 'all':
            default:
              return true;
          }
        }).toList();

        if (filtered.isEmpty) {
          return Center(child: Text(filter == 'poisonous' ? 'No poisonous plants found' : 'No safe plants found'));
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            final plant = filtered[index];
            return SavedItem(plant: plant, onTap: () => onItemTap?.call(plant));
          },
        );
      },
    );
  }

}

