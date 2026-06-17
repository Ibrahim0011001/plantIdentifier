import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:http_parser/http_parser.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/plant_result_model.dart';

class PlantRepo {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  PlantRepo(this.firestore, this.auth);

  Future<List<String>> getUserImages(String userId) async {
    final supabase = Supabase.instance.client;

    final files = await supabase.storage.from('plants').list(path: userId);

    return files.map((file) {
      final path = 'plants/$userId/${file.name}';

      return supabase.storage.from('plants').getPublicUrl(path);
    }).toList();
  }

  Future<PlantResultModel> identifyPlant(File imageFile) async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception("User not logged in");

    final url = Uri.parse(
      "https://safia-05-plantguard-binary.hf.space/identify",
    );
    var request = http.MultipartRequest('POST', url);

    final extension = imageFile.path.split('.').last.toLowerCase();
    final mimeType = (extension == 'png') ? 'png' : 'jpeg';

    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
        contentType: MediaType('image', mimeType),
      ),
    );

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        double confidence = 0.0;
        if (data['confidence_percent'] != null) {
          confidence =
              double.tryParse(
                data['confidence_percent'].toString().replaceAll('%', ''),
              ) ??
              0.0;
        }

        double toxicPercent = 0.0;
        if (data['toxic_percent'] != null) {
          toxicPercent =
              double.tryParse(
                data['toxic_percent'].toString().replaceAll('%', ''),
              ) ??
              0.0;
        }

        double nonToxicPercent = 0.0;
        if (data['Non-toxic_percent'] != null) {
          nonToxicPercent =
              double.tryParse(
                data['Non-toxic_percent'].toString().replaceAll('%', ''),
              ) ??
              0.0;
        }

        String imageUrl = '';

        try {
          if (await imageFile.exists()) {
            final supabase = Supabase.instance.client;

            final fileName =
                'plants/${currentUser.uid}/${DateTime.now().millisecondsSinceEpoch}.jpg';

            await supabase.storage
                .from('plants')
                .upload(
                  fileName,
                  imageFile,
                  fileOptions: const FileOptions(contentType: 'image/jpeg'),
                );

            imageUrl = supabase.storage.from('plants').getPublicUrl(fileName);
          } else {
            imageUrl = imageFile.path;
          }
        } catch (e) {
          imageUrl = imageFile.path;
        }
        return PlantResultModel(
          userId: currentUser.uid,
          name: data['plant_status'] ?? "Detected Plant",
          poisonous: data['is_poisonous'] ?? false,
          toxicPercent: toxicPercent,
          nonToxicPercent: nonToxicPercent,
          confidence: confidence,
          plantStatus: data['plant_status'] ?? "Unknown",
          advice: data['advice'] ?? "Stay away and call emergency if touched.",
          imageUrl: imageUrl,
          location: null,
        );
      } else {
        throw Exception(
          "Server Error ${response.statusCode}: ${response.body}",
        );
      }
    } catch (e) {
      throw Exception("Connection Error: $e");
    }
  }

  Future<void> savePlantAnalysis(PlantResultModel result) async {
    try {
      final currentUser = auth.currentUser;
      if (currentUser == null) throw Exception("User not logged in");

      final plantData = {
        "userId": result.userId,
        "name": result.name,
        "is_poisonous": result.poisonous,
        "confidence_percent": result.confidence,
        "toxic_percent": result.toxicPercent,
        "Non-toxic_percent": result.nonToxicPercent,
        "plant_status": result.plantStatus,
        "advice": result.advice,
        "imageUrl": result.imageUrl,
        "location": result.location,
        "savedAt": FieldValue.serverTimestamp(),
      };

      await firestore.collection("plants").add(plantData);
    } catch (e) {
      throw Exception("Failed to save plant: $e");
    }
  }

  Future<void> updatePlantLocation(
    String plantId,
    Map<String, dynamic> location,
  ) async {
    try {
      await firestore.collection("plants").doc(plantId).update({
        "location": location,
      });
    } catch (e) {
      throw Exception("Failed to update location: $e");
    }
  }

  Future<String> uploadImageToStorage(File imageFile, String userId) async {
    try {
      if (!await imageFile.exists()) {
        throw Exception("File does not exist");
      }

      final fileName =
          'plants/$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = FirebaseStorage.instance.ref().child(fileName);

      final uploadTask = await ref.putFile(imageFile);
      final downloadUrl = await uploadTask.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      return imageFile.path;
    }
  }

  Future<void> fixAllUserIds() async {
    final currentUser = auth.currentUser;
    if (currentUser == null) return;

    final batch = firestore.batch();
    final snapshot = await firestore.collection('plants').get();
    int count = 0;

    for (var doc in snapshot.docs) {
      if (!doc.data().containsKey('userId')) {
        batch.update(doc.reference, {'userId': currentUser.uid});
        count++;
      }
    }

    if (count > 0) await batch.commit();
  }
}
