/*import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo repo;

  AuthCubit(this.repo) : super(AuthInitial());

  Future<void> signup({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(AuthLoading());

    try {
      final   user = await repo.signup(
        email: email,
        password: password,
        name: name,
      );

      emit(AuthAuthenticated(user ));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signin({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      final user = await repo.signin(
        email: email,
        password: password,
      );

      emit(AuthAuthenticated(user ));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    await repo.logout();
    emit(AuthInitial());
  }
}*/
// features/auth/presentaion/cubit/auth_cubit.dart
// lib/features/auth/presentaion/cubit/auth_cubit.dart
// lib/features/auth/presentaion/cubit/auth_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/auth/data/repo/auth_repo.dart';
import 'package:test123/features/auth/data/model/user_model.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  // ✅ التعديل هنا: استدعاء دالة الفحص بمجرد إنشاء الكيوبت
  AuthCubit(this.authRepo) : super(AuthInitial()) {
   checkLoggedInUser();
  }

  /// ✅ دالة لفحص حالة تسجيل الدخول عند فتح التطبيق
  Future<void> checkLoggedInUser() async {
    try {
      // نبدأ بحالة التحميل لنعطي الـ Splash Screen إشارة للانتظار
      emit(AuthLoading());
      
      final user = await authRepo.checkCurrentUser();
      
      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(AuthInitial()); // لا يوجد مستخدم، اذهب لصفحة الـ Login
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await authRepo.login(email, password);
      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(AuthError('Login failed'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signup(String email, String password, String name,String  emergencycontact  ) async {
    emit(AuthLoading());
    try {
      final user = await authRepo.signup(email, password, name,emergencycontact);
      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(AuthError('Signup failed'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    try {
      await authRepo.logout();
      emit(AuthInitial());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> updateUserProfile(Map<String, dynamic> updates) async {
    try {
      await authRepo.updateUserProfile(updates);
      await refreshUser();
    } catch (e) {
      emit(AuthError('Failed to update profile: $e'));
    }
  }

  Future<void> deleteAccount() async {
    try {
      await authRepo.deleteAccount();
      emit(AuthInitial());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> refreshUser() async {
    final user = await authRepo.refreshUser();
    if (user != null) {
      emit(AuthSuccess(user));
    }
  }

  UserModel? getCurrentUser() {
    return authRepo.getCurrentUser();
  }
}