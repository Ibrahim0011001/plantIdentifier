/*


import 'package:test123/features/auth/data/model/user_model.dart';

import '../../../../core/services/firebase_services.dart';

class AuthRepo {
  final FirebaseServices firebaseServices;

  AuthRepo(this.firebaseServices);

  Future<UserModel
  > signup({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final user = UserModel(
        uid:'' ,
        name: name,
        email: email,
      );

  return   await firebaseServices.signup(
        email: email,
        password: password,
      user: user,
      );
    
    } catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<UserModel
  > signin({
    required String email,
    required String password,
  }) async {
    try {
   return    await firebaseServices.signin(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception(_handleError(e));
    }
  }

  Future<void> logout() async {
    await firebaseServices.logout();
  }

  /// 🔥 Centralized Error Handling
  String _handleError(dynamic e) {
    if (e.toString().contains('email-already-in-use')) {
      return "Email already exists";
    } else if (e.toString().contains('wrong-password')) {
      return "Wrong password";
    } else if (e.toString().contains('user-not-found')) {
      return "User not found";
    } else {
      return "Something went wrong";
    }
  }
}*/
// features/auth/data/repo/auth_repo.dart
// lib/features/auth/data/repo/auth_repo.dart
// lib/features/auth/data/repo/auth_repo.dart
  //Stream<User?> get authStateChanges => FirebaseAuth.instance.authStateChanges();
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:test123/core/services/firebase_services.dart';
import '../model/user_model.dart';

class AuthRepo {
  final FirebaseServices firebaseServices;

  AuthRepo(this.firebaseServices);

  /// ✅ دالة التحقق من المستخدم (تُستخدم في الـ SplashScreen)
  /// تقوم بجلب المستخدم من Firebase Auth ثم جلب بياناته الكاملة من Firestore
  Future<UserModel?> checkCurrentUser() async {
    final User? user = firebaseServices.getCurrentUser();
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  /// ✅ تسجيل الدخول
  Future<UserModel?> login(String email, String password) async {
    final user = await firebaseServices.signIn(email, password);
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  /// ✅ إنشاء حساب جديد
  Future<UserModel?> signup(String email, String password, String name,String  emergencycontact  
) async {
    final user = await firebaseServices.signUp(email, password, name,emergencycontact);
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  /// ✅ تسجيل الخروج
  Future<void> logout() async {
    await firebaseServices.signOut();
  }

  /// ✅ تحديث بيانات البروفايل
  Future<UserModel?> updateUserProfile(Map<String, dynamic> updates) async {
    final user = firebaseServices.getCurrentUser();
    if (user == null) throw Exception('No user logged in');

    if (updates.containsKey('displayName')) {
      await user.updateDisplayName(updates['displayName']);
    }

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .update(updates);

    return await _getUserData(user);
  }

  /// ✅ حذف الحساب نهائياً
  Future<void> deleteAccount() async {
    final user = firebaseServices.getCurrentUser();
    if (user == null) throw Exception('No user logged in');

    await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();
    await user.delete();
  }

  /// ✅ تحديث بيانات المستخدم الحالية
  Future<UserModel?> refreshUser() async {
    final user = firebaseServices.getCurrentUser();
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  /// ✅ جلب بيانات المستخدم الحالية (بدون Future)
  UserModel? getCurrentUser() {
    final user = firebaseServices.getCurrentUser();
    if (user != null) {
      return UserModel.fromFirebaseUser(user);
    }
    return null;
  }

  /// 🔒 دالة داخلية لجلب البيانات من Firestore
  Future<UserModel?> _getUserData(User user) async {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
    
    if (doc.exists) {
      return UserModel.fromFirebaseUser(user, additionalData: doc.data());
    }
    
    return UserModel.fromFirebaseUser(user);
  }
}