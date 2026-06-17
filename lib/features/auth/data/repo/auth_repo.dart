import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:plantidentifier/core/services/firebase_services.dart';
import '../model/user_model.dart';

class AuthRepo {
  final FirebaseServices firebaseServices;

  AuthRepo(this.firebaseServices);

  Future<UserModel?> checkCurrentUser() async {
    final User? user = firebaseServices.getCurrentUser();
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  Future<UserModel?> login(String email, String password) async {
    final user = await firebaseServices.signIn(email, password);
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  Future<UserModel?> signup(
    String email,
    String password,
    String name,
    String emergencycontact,
  ) async {
    final user = await firebaseServices.signUp(
      email,
      password,
      name,
      emergencycontact,
    );
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  Future<void> logout() async {
    await firebaseServices.signOut();
  }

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

  Future<void> deleteAccount() async {
    final user = firebaseServices.getCurrentUser();
    if (user == null) throw Exception('No user logged in');

    await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();
    await user.delete();
  }

  Future<UserModel?> refreshUser() async {
    final user = firebaseServices.getCurrentUser();
    if (user != null) {
      return await _getUserData(user);
    }
    return null;
  }

  UserModel? getCurrentUser() {
    final user = firebaseServices.getCurrentUser();
    if (user != null) {
      return UserModel.fromFirebaseUser(user);
    }
    return null;
  }

  Future<UserModel?> _getUserData(User user) async {
    final doc =
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

    if (doc.exists) {
      return UserModel.fromFirebaseUser(user, additionalData: doc.data());
    }

    return UserModel.fromFirebaseUser(user);
  }
}

