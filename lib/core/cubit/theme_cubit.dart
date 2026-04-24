/*import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(false);
  static const THEME_STATUS = "THEME_STATUS";
  bool _darkTheme = false;

  bool get getIsDarkTheme => _darkTheme;

  Future<void> setDarkTheme({required bool themeValue}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(THEME_STATUS, themeValue);
    _darkTheme = themeValue;
  }

  Future<bool> getTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _darkTheme = prefs.getBool(THEME_STATUS) ?? false;
    return _darkTheme;
  }

  /*  static const _key = 'is_dark';

  ThemeCubit() : super(false);

  /// تحميل الحالة من التخزين
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_key) ?? false;
    emit(isDark);
  }

  /// تغيير الحالة + حفظها
  Future<void> toggle(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
    emit(value);
  }*/
}
*/
// في ملف theme_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(false) {
    loadTheme(); // تحميل الثيم المخزن عند بدء تشغيل الـ Cubit
  }

  static const String _themeKey = "THEME_STATUS";

  /// تحميل الثيم من SharedPreferences
  Future<void> loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;
    emit(isDark); // تحديث الحالة في الـ Cubit
  }

  /// تغيير الثيم (فاتح/داكن)
  Future<void> setDarkTheme({required bool themeValue}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, themeValue);
    emit(themeValue); // تحديث الـ UI فوراً
  }

  // دالة مساعدة لتبديل الثيم بسهولة
  Future<void> toggleTheme() async {
    final currentState = state; // state هي القيمة الحالية (true/false)
    await setDarkTheme(themeValue: !currentState);
  }
}