
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final Timestamp? createdAt;
  final String? birthYear;  
  final String? emergencycontact;

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.createdAt,
    this.birthYear,
    this.emergencycontact,

  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
      'birthYear': birthYear,
      'emergencycontact': emergencycontact,
  
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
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
      birthYear: map['birthYear']?.toString(), 
      emergencycontact: map['emergencycontact']?.toString(),
 
    );
  }

  factory UserModel.fromFirebaseUser(User user, {Map<String, dynamic>? additionalData}) {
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
      birthYear: additionalData?['birthYear']?.toString(), 
      emergencycontact: additionalData?['emergencycontact']?.toString(),
    );
  }
}
