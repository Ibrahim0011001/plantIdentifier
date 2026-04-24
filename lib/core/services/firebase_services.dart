/*import 'dart:developer';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:test123/features/auth/data/model/user_model.dart';

class FirebaseServices {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  FirebaseServices(this._auth, this._db);

  /// ✅ Signup + save user in Firestore
  Future<UserModel> signup({
    required String email,
    required String password,
    required UserModel user,
  }) async {
    try {
      // 1️⃣ Create auth user
      final userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      log('UID: $uid');

      // 2️⃣ Create new user model with UID
      final newUser = UserModel(
        uid: uid,
        name: user.name,
        email: user.email,
      );

      // 3️⃣ Save user data in Firestore
      await _db
          .collection("users")
          .doc(uid)
          .set(newUser.toMap(    ));

      log('User saved in Firestore');

      return newUser; // 🔥 مهم جدًا
    } catch (e) {
      log('Signup error: $e');
      rethrow;
    }
  }

  /// ✅ Signin
  Future<UserModel> signin({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential =
          await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      final doc =
          await _db.collection('users').doc(uid).get();

      if (!doc.exists) {
        throw Exception('User data not found');
      }

      log('Signin success: $uid');

      return UserModel.fromMap(doc.data()!);
    } catch (e) {
      log('Signin error: $e');
      rethrow;
    }
  }

  /// ✅ Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// ✅ Test internet
  Future<void> testInternet() async {
    try {
      await InternetAddress.lookup('google.com');
      log('Internet OK');
    } catch (e) {
      log('No Internet: $e');
    }
  }
}*/
// lib/core/services/firebase_services.dart
// lib/core/services/firebase_services.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseServices {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  FirebaseServices(this.auth, this.firestore);

  Future<User?> signIn(String email, String password) async {
    try {
      final userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<User?> signUp(String email, String password, String name,String  emergencycontact  ) async {
    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // تحديث اسم المستخدم
      await userCredential.user?.updateDisplayName(name);
      
      // حفظ بيانات المستخدم في Firestore
      await firestore.collection('users').doc(userCredential.user?.uid).set({
        'name': name,
        'email': email,
        'displayName': name,
        'emergencycontact':emergencycontact,
        'createdAt': FieldValue.serverTimestamp(),
      });
      
      return userCredential.user;
    } catch (e) {
      throw Exception('Signup failed: $e');
    }
  }

  Future<void> signOut() async {
    await auth.signOut();
  }

  User? getCurrentUser() {
    return auth.currentUser;
  }
}