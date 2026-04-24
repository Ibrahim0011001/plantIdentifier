import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../data/model/plant_result_model.dart';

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
      return Scaffold(
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                "Please login to view your saved plants",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Plants"),
        backgroundColor: Colors.green[700],
        elevation: 0,
      ),
      body: Column(
        children: [
          /// 🔽 فلترة
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField<String>(
              value: filter,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Filter by",
                prefixIcon: Icon(Icons.filter_list),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: const [
                DropdownMenuItem(value: "all", child: Text("All Plants")),
                DropdownMenuItem(value: "poisonous", child: Text("Poisonous Plants")),
                DropdownMenuItem(value: "safe", child: Text("Safe Plants")),
              ],
              onChanged: (value) {
                setState(() {
                  filter = value!;
                });
              },
            ),
          ),

          /// 📦 قائمة النباتات
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection("plants")
                  .where("userId", isEqualTo: userId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text('Error: ${snapshot.error}'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => setState(() {}),
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.local_florist, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          "No saved plants found",
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Start identifying plants to save them!",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                final docs = snapshot.data!.docs;

                final plants = docs
                    .map((doc) => PlantResultModel.fromMap(
                          doc.data() as Map<String, dynamic>,
                        ))
                    .toList()
                  ..sort((a, b) => b.confidence.compareTo(a.confidence));

                // تطبيق الفلترة
                final filteredPlants = plants.where((plant) {
                  switch (filter) {
                    case "poisonous":
                      return plant.poisonous == true;
                    case "safe":
                      return plant.poisonous == false;
                    case "all":
                    default:
                      return true;
                  }
                }).toList();

                if (filteredPlants.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          filter == "poisonous" ? Icons.warning : Icons.check_circle,
                          size: 64,
                          color: filter == "poisonous" ? Colors.red : Colors.green,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          filter == "poisonous"
                              ? "No poisonous plants found"
                              : "No safe plants found",
                          style: const TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: filteredPlants.length,
                  itemBuilder: (context, index) {
                    final plant = filteredPlants[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: _buildPlantImage(plant),
                        title: Text(
                          plant.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(
                              "Confidence: ${plant.confidence.toStringAsFixed(1)}%",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                            if (plant.name != null &&
                                plant.name!.isNotEmpty)
                              Text(
                                plant.name!,
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                          ],
                        ),
                        trailing: Chip(
                          label: Text(
                            plant.poisonous ? "Poisonous" : "Safe",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          backgroundColor: plant.poisonous ? Colors.red : Colors.green,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        onTap: () {
                          _navigateToDetails(plant);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () {
          // إعادة تعيين الفلتر إلى الكل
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

  /// عرض الصورة مع معالجة الأخطاء
  Widget _buildPlantImage(PlantResultModel plant) {
    // محاولة عرض الصورة من المسار المحلي
    if (plant.imageUrl.isNotEmpty) {
      try {
        final file = File(plant.imageUrl);
        if (file.existsSync()) {
          return CircleAvatar(
            radius: 28,
            backgroundColor: plant.poisonous ? Colors.red[100] : Colors.green[100],
            backgroundImage: FileImage(file),
            child: plant.imageUrl.isEmpty
                ? Icon(
                    Icons.local_florist,
                    color: plant.poisonous ? Colors.red : Colors.green,
                    size: 28,
                  )
                : null,
          );
        } else {
          // إذا كان الملف غير موجود، عرض أيقونة بديلة
          return CircleAvatar(
            radius: 28,
            backgroundColor: plant.poisonous ? Colors.red[100] : Colors.green[100],
            child: Icon(
              Icons.broken_image,
              color: plant.poisonous ? Colors.red : Colors.green,
              size: 28,
            ),
          );
        }
      } catch (e) {
        // في حالة حدوث خطأ في قراءة الملف
        return CircleAvatar(
          radius: 28,
          backgroundColor: plant.poisonous ? Colors.red[100] : Colors.green[100],
          child: Icon(
            Icons.local_florist,
            color: plant.poisonous ? Colors.red : Colors.green,
            size: 28,
          ),
        );
      }
    } else {
      // إذا لم يكن هناك مسار صورة
      return CircleAvatar(
        radius: 28,
        backgroundColor: plant.poisonous ? Colors.red[100] : Colors.green[100],
        child: Icon(
          Icons.local_florist,
          color: plant.poisonous ? Colors.red : Colors.green,
          size: 28,
        ),
      );
    }
  }

  /// الانتقال إلى صفحة التفاصيل
  void _navigateToDetails(PlantResultModel plant) {
    // يمكنك تخصيص هذا حسب شاشة التفاصيل الخاصة بك
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 50,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (plant.imageUrl.isNotEmpty)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(plant.imageUrl),
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(Icons.broken_image, size: 50),
                        ),
                      );
                    },
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Text(
              plant.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (plant.name != null && plant.name!.isNotEmpty)
              Text(
                plant.name!,
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[600],
                ),
              ),
            const SizedBox(height: 16),
            Chip(
              label: Text(
                plant.poisonous ? "⚠️ Poisonous" : "✅ Safe",
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: plant.poisonous ? Colors.red : Colors.green,
            ),
            const SizedBox(height: 16),
            Text(
              "Confidence: ${plant.confidence.toStringAsFixed(1)}%",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            if (plant.safety != null && plant.safety!.isNotEmpty)
              Text(
                plant.category!,
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
            const SizedBox(height: 20),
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
          ],
        ),
      ),
    );
  }
}