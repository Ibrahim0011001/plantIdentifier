/*import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/model/plant_result_model.dart';
import '../../cubit/camera_cubit.dart';
import 'map_sclect_screen.dart';

class ResultScreen extends StatefulWidget {
  final PlantResultModel result;

  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late PlantResultModel result;

  @override
  void initState() {
    super.initState();
    result = widget.result;
  }

  /// 📍 فتح الخريطة وحفظ الموقع
  Future<void> _openMapAndSave() async {
    final loc = await Navigator.push<Map<String, double>>(
      context,
      MaterialPageRoute(builder: (_) => const MapSelectScreen()),
    );

    if (loc != null) {
      context.read<CameraCubit>().updateLocation(result, loc);

      setState(() {
        result = result.copyWith(location: loc);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Location saved successfully")),
      );
    }
  }

  /// 🚨 زر الطوارئ
  void _showEmergencyDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Emergency Contact'),
        content: const Text('Call: +20 100 000 0000 (simulation)'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Calling emergency contact...')),
              );
            },
            child: const Text('Call'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final poisonous = result.poisonous;
    final safety = result.safety;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Result'),
        backgroundColor: Colors.green[700],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// 🌿 صورة النبات
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.file(
              File(result.imageUrl),
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 16),

          /// 🌿 الاسم + حالة السمية
          Row(
            children: [
              Expanded(
                child: Text(
                  result.name,
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Chip(
                label: Text(
                  poisonous ?   'Poisonous ⚠️':'Safe ✅',
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor:
                    poisonous ? Colors.red : Colors.green[700],
              ),
            ],
          ),

          const SizedBox(height: 6),

          /// 🔥 نسبة الثقة
          Text(
            "Confidence: ${result.confidence.toStringAsFixed(2)}%",
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 10),

          Text(
            "Category: ${result.category}",
            style: const TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 20),

          /// 🧪 تعليمات الأمان
          const Text(
            'Safety Instructions',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          ...safety.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text("• $s"),
            ),
          ),

          const SizedBox(height: 24),

          /// 🚨 يظهر فقط لو النبات سام
          if (poisonous)
            ElevatedButton.icon(
              icon: const Icon(Icons.call),
              label: const Text("Call Emergency Contact"),
              onPressed: _showEmergencyDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                    const EdgeInsets.symmetric(vertical: 14),
              ),
            ),

          const SizedBox(height: 12),

          /// 📍 تحديد موقع
          ElevatedButton.icon(
            icon: const Icon(Icons.location_pin),
            label: const Text("Mark on Map"),
            onPressed: _openMapAndSave,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[700],
              padding:
                  const EdgeInsets.symmetric(vertical: 14),
            ),
          ),

          const SizedBox(height: 16),

          /// 🗺 عرض الموقع لو محفوظ
          if (result.location != null)
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Saved Location",
                      style: TextStyle(
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text("Latitude: ${result.location!['lat']}"),
                    Text("Longitude: ${result.location!['lng']}"),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}*/
// lib/features/home/presntaion/screens/PlantResultScreen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:test123/core/services/emergency_service.dart';
import 'package:test123/features/home/data/model/plant_result_model.dart';


class ResultScreen extends StatefulWidget {
  final PlantResultModel result;
  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late PlantResultModel result;

  @override
  void initState() {
    super.initState();
    result = widget.result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plant Result'), backgroundColor: Colors.green[700]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.file(File(result.imageUrl), height: 220, fit: BoxFit.cover),
          const SizedBox(height: 16),
          Text(result.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text("Confidence: ${result.confidence}%", style: const TextStyle(color: Colors.grey)),
          const Divider(),
          ...result.safety.map((s) => Text("• $s")),
          const SizedBox(height: 20),
          if (result.poisonous)
  ElevatedButton.icon(
    onPressed: () async {
      // إظهار لودر بسيط لحد ما الرقم ييجي من الفايربيز
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      await EmergencyService.callEmergencyContact();

      // ignore: use_build_context_synchronously
      Navigator.pop(context); // إخفاء اللودر
    },
    icon: const Icon(Icons.phone_forwarded, color: Colors.white),
    label: const Text("Call Emergency Contact"),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      
    ),
    
  ),
        ],
      ),
    );
  }
}