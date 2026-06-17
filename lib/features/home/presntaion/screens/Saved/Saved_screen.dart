import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:plantidentifier/core/core.dart';
import 'package:plantidentifier/features/home/data/model/plant_result_model.dart';
import 'package:plantidentifier/features/home/presntaion/screens/Saved/saved_widgets/saved_filter.dart';
import 'package:plantidentifier/features/home/presntaion/screens/Saved/saved_widgets/saved_list.dart';

class SavedPlantsScreen extends StatefulWidget {
  const SavedPlantsScreen({super.key});

  @override
  State<SavedPlantsScreen> createState() => _SavedPlantsScreenState();
}

class _SavedPlantsScreenState extends State<SavedPlantsScreen> {
  String filter = "all";
  String? userId;

  @override
  void initState() {
    super.initState();
    userId = FirebaseAuth.instance.currentUser?.uid;
  }

  @override
  Widget build(BuildContext context) {
    if (userId == null) {
      return const Scaffold(body: LoginRequiredWidget());
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Plants"),
        backgroundColor: Colors.green[700],
        elevation: 0,
      ),
      body: Column(
        children: [
          SavedFilter(
            value: filter,
            onChanged: (v) => setState(() => filter = v ?? 'all'),
          ),
          Expanded(
            child: SavedList(
              userId: userId!,
              filter: filter,
              onItemTap: _showPlantDetails,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () {
          setState(() {
            filter = "all";
          });
        },
        icon: const Icon(Icons.clear_all),
        label: const Text("Reset Filter"),
        backgroundColor: Colors.green[700],
      ),
    );
  }

  void _showPlantDetails(PlantResultModel plant) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.9,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            expand: false,
            builder: (context, scrollController) {
              return SingleChildScrollView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          // ignore: deprecated_member_use
                          ).disabledColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (plant.imageUrl.isNotEmpty)
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            plant.imageUrl,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 220,
                                alignment: Alignment.center,
                                child: const Icon(Icons.broken_image, size: 50),
                              );
                            },
                          ),
                        ),
                      ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color:
                            plant.poisonous
                                ? Colors.red[100]
                                : Colors.green[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        plant.plantStatus,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color:
                              plant.poisonous
                                  ? Colors.red[800]
                                  : Colors.green[800],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Analysis percentages card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _buildInfoRow(
                              "Confidence",
                              "${plant.confidence}%",
                              Colors.blue,
                            ),
                            const Divider(),
                            _buildInfoRow(
                              "Toxicity",
                              "${plant.toxicPercent}%",
                              plant.poisonous ? Colors.red : Colors.orange,
                            ),
                            //  const Divider(),
                            //_buildInfoRow("Safety", "${plant.nonToxicPercent}%", Colors.green),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Saved location section
                    if (plant.location != null &&
                        plant.location!['address'] != null) ...[
                      const Text(
                        "📍 Saved Location",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plant.location!['address'] as String,
                              style: const TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 16,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "Lat: ${(plant.location!['latitude'] as double).toStringAsFixed(6)}",
                                  style: TextStyle(fontSize: 12),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  Icons.location_on,
                                  size: 16,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "Lng: ${(plant.location!['longitude'] as double).toStringAsFixed(6)}",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),

                    // Close button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[700],
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Close"),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
    );
  }

  Widget _buildInfoRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

