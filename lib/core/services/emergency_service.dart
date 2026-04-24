// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyService {
  // دالة لجلب الرقم والاتصال به
  static Future<void> callEmergencyContact() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) throw "User not logged in";

      // جلب بيانات المستخدم من الفايربيز
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (userDoc.exists && userDoc.data() != null) {
        // استخراج رقم الطوارئ
        String? phoneNumber = userDoc.get('emergencyContact');

        if (phoneNumber != null && phoneNumber.isNotEmpty) {
          final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
          if (await canLaunchUrl(launchUri)) {
            await launchUrl(launchUri);
          }
        } else {
          print("No emergency contact found for this user");
        }
      }
    } catch (e) {
      print("Error fetching emergency contact: $e");
    }
  }
}