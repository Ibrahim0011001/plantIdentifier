// ignore_for_file: avoid_print

/*import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import '../model/plant_result_model.dart';
 
class PlantRepo {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  PlantRepo(this.firestore, this.auth);



  /// حفظ نتيجة النبات في Firestore
  Future<void> saveResult(PlantUserModel result) async {
    await firestore.collection("plants").add(result.toMap());
  }
  Future<void> fixAllUserIds() async {
  final currentUser = FirebaseAuth.instance.currentUser;
  if (currentUser == null) return;

  final batch = FirebaseFirestore.instance.batch();
  final snapshot = await FirebaseFirestore.instance
      .collection('plants')
      .get();

  int count = 0;
  for (var doc in snapshot.docs) {
    final data = doc.data();
    if (!data.containsKey('userId') || data['userId'] == null) {
      batch.update(doc.reference, {'userId': currentUser.uid});
      count++;
    }
  }

  if (count > 0) {
    await batch.commit();
    print('تم تحديث $count نبات');
  }
}
 
  Future<PlantUserModel> analyzePlant(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(bytes);

  final response = await http.post(
  Uri.parse("https://safia-05-plantguard-binary.hf.space"),
  headers: {
    "Content-Type": "application/json",
    //"Api-Key": "Xu1CwYJ3zj9Fa3ovG09pJq97QJngQ8xSm7ohA2IO4OLqNoFASf",
  },
  body: jsonEncode({
    "images": [base64Image],
    "classification_level": "species",
    "health": "all"
  }),
);
print(response.body);
   final data = jsonDecode(response.body);

final suggestion =
    data["result"]["classification"]["suggestions"][0];

final plantName = suggestion["name"];
final confidence =
    (suggestion["probability"] ?? 0.0) * 100;
//  final diseases = data["result"]["health_assessment"];
bool isPoisonous = false;

try {
  final toxicity =
      suggestion["details"]?["toxicity"];

  if (toxicity != null && toxicity["poisonous"] == true) {
    isPoisonous = true;
  }
} catch (_) {
  isPoisonous = false;
}
final currentUser = FirebaseAuth.instance.currentUser;
    return PlantResultModel(
      name: plantName,
      poisonous: isPoisonous,
      confidence: confidence,
      category: "AI Identified",
       userId: currentUser!.uid,
      safety: isPoisonous
          ? [
              "This plant may be toxic.",
              "Avoid ingestion.",
              "Keep away from pets and children."
            ]
          : ["No toxicity information found."],
      imageUrl: imageFile.path,
    );
  }
}*/
// lib/features/home/data/repo/plant_repo.dart
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http_parser/http_parser.dart'; // ضرورية لتحديد نوع الصورة
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import '../model/plant_result_model.dart';

class PlantRepo {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  PlantRepo(this.firestore, this.auth);
//convert image

  /// رفع الصورة وتحليلها من الـ API الجديد
   Future<PlantResultModel> identifyPlant(File imageFile) async {
    final currentUser = auth.currentUser;
    if (currentUser == null) throw Exception("User not logged in");
    final url = Uri.parse("https://safia-05-plantguard-binary.hf.space/identify");

  var request = http.MultipartRequest('POST', url);
// final bytes = await imageFile.readAsBytes();


    // تحديد نوع الصورة بناءً على الامتداد
    final extension = imageFile.path.split('.').last.toLowerCase();
    final mimeType = (extension == 'png') ? 'png' : 'jpeg';

    // ✅ الحل هنا: استخدام fromPath بدل fromBytes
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

      // Debug
      print("Status: ${response.statusCode}");
      print("Body: ${response.body}");
      print("Final Path: ${imageFile.path}");
print("Size: ${await imageFile.length()} bytes");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        double conf = 0.0;
        if (data['confidence'] != null) {
          conf = double.tryParse(
                data['confidence'].toString().replaceAll('%', ''),
              ) ??
              0.0;
        }

        return PlantResultModel(
          userId: currentUser.uid,
          name: data['plant_status'] ?? "Detected Plant",
          poisonous: data['is_poisonous'] ?? false,
          confidence: conf,
          category: "AI Analysis",
          safety: [data['advice'] ?? "No advice provided"],
          imageUrl: imageFile.path,
        );
      } else {
        throw Exception("Server Error ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      throw Exception("Connection Error: $e");
    }
  }
//save plants
  Future<void> savePlantAnalysis(PlantResultModel result) async {
    await firestore.collection("plants").add(result.toMap());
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