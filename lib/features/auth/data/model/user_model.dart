/*class UserModel {
  final String uid;
  final String name;
  final String email;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
    );
  }
Map<String, dynamic> toMap() {
  return {
    'uid': uid,
    'name': name,
    'email': email,
  };
  }
}*/
// lib/features/auth/data/model/user_model.dart
// lib/features/auth/data/model/user_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final Timestamp? createdAt;
  final String? birthYear;  // هيفضل String عشان السنة بس
  final String? emergencyContact;
  //final String? emergencyContact2;

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.createdAt,
    this.birthYear,
    this.emergencyContact,
 //   this.emergencyContact2,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
      'birthYear': birthYear,
      'emergencyContact1': emergencyContact,
    //  'emergencyContact2': emergencyContact2,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    // معالجة createdAt
    Timestamp? createdAt;
    if (map['createdAt'] != null) {
      if (map['createdAt'] is Timestamp) {
        createdAt = map['createdAt'];
      } else if (map['createdAt'] is String) {
        createdAt = Timestamp.fromDate(DateTime.parse(map['createdAt']));
      }
    }

    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      displayName: map['displayName']?.toString(),
      photoUrl: map['photoUrl']?.toString(),
      createdAt: createdAt,
      birthYear: map['birthYear']?.toString(), // تأكد إنها String
      emergencyContact: map['emergencyContact1']?.toString(),
  //    emergencyContact2: map['emergencyContact2']?.toString(),
    );
  }

  factory UserModel.fromFirebaseUser(User user, {Map<String, dynamic>? additionalData}) {
    // معالجة createdAt
    Timestamp? createdAt;
    if (additionalData?['createdAt'] != null) {
      if (additionalData!['createdAt'] is Timestamp) {
        createdAt = additionalData['createdAt'];
      } else if (additionalData['createdAt'] is String) {
        createdAt = Timestamp.fromDate(DateTime.parse(additionalData['createdAt']));
      }
    }

    return UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: additionalData?['displayName']?.toString() ?? user.displayName,
      photoUrl: additionalData?['photoUrl']?.toString() ?? user.photoURL,
      createdAt: createdAt,
      birthYear: additionalData?['birthYear']?.toString(), // تأكد إنها String
      emergencyContact: additionalData?['emergencyContact1']?.toString(),
   //   emergencyContact2: additionalData?['emergencyContact2']?.toString(),
    );
  }
}
// != null 
        // ? DateTime.parse(additionalData?['createdAt']) 
         //: user.metadata.creationTime,