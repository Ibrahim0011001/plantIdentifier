import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CommunityPostModel {
  final String id; // معرف البوست من Firestore
  final String userId; // معرف المستخدم الذي أنشأ البوست
  final String userName;
  final String description;
  final String? imageUrl;
  final Map<String, int> votes;
  final Map<String, bool> userVotes; // لتتبع تصويت المستخدم الحالي
  final DateTime timestamp;

  CommunityPostModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.description,
    this.imageUrl,
    required this.votes,
    required this.userVotes,
    required this.timestamp,
  });

CommunityPostModel copyWith({
    String? id,
    String? userId,
    String? userName,
    String? description,
    String? imageUrl,
    DateTime? timestamp,
   Map<String, int>? votes,
    Map<String, bool>? userVotes,
  }) {
    return CommunityPostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      timestamp: timestamp ?? this.timestamp,
      userVotes: userVotes ?? this.userVotes, votes: votes??this.votes, 
    );
  }
  Map<String, dynamic> toMap() => {
        "userId": userId,
        "userName": userName,
        "description": description,
        if (imageUrl != null) "imageUrl": imageUrl,
        "votes": votes,
        "userVotes": userVotes,
        "timestamp": timestamp,
      };

  factory CommunityPostModel.fromMap(Map<String, dynamic> map, String docId) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    
    // معالجة القيم null وإعطاء قيم افتراضية
    final userId = map["userId"] as String? ?? "";
    final userName = map["userName"] as String? ?? "Unknown";
    final description = map["description"] as String? ?? "";
    final imageUrl = map["imageUrl"] as String?;
    
    // معالجة votes
    Map<String, int> votes;
    if (map["votes"] != null && map["votes"] is Map) {
      votes = Map<String, int>.from(map["votes"].map(
        (key, value) => MapEntry(key, value as int)
      ));
    } else {
      votes = {
        "poisonous": 0,
        "notPoisonous": 0,
        "allergic": 0,
      };
    }
    
    // معالجة userVotes للمستخدم الحالي
    Map<String, bool> userVotes = {};
    if (currentUserId != null && 
        map["userVotes"] != null && 
        map["userVotes"][currentUserId] != null) {
      userVotes = Map<String, bool>.from(map["userVotes"][currentUserId]);
    }
    
    // معالجة timestamp
    DateTime timestamp;
    if (map["timestamp"] != null && map["timestamp"] is Timestamp) {
      timestamp = (map["timestamp"] as Timestamp).toDate();
    } else {
      timestamp = DateTime.now();
    }
    
    return CommunityPostModel(
      id: docId,
      userId: userId,
      userName: userName,
      description: description,
      imageUrl: imageUrl,
      votes: votes,
      userVotes: userVotes,
      timestamp: timestamp,
    );
  }
  
  // نسخة من المودل بدون userVotes (للاستخدام في create)
  Map<String, dynamic> toCreateMap() => {
        "userId": userId,
        "userName": userName,
        "description": description,
        if (imageUrl != null) "imageUrl": imageUrl,
        "votes": votes,
        "userVotes": userVotes,
        "timestamp": FieldValue.serverTimestamp(),
      };
}