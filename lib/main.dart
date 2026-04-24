import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:test123/core/cubit/theme_cubit.dart';
import 'package:test123/core/cubit/language_cubit.dart'; // أضف هذا
import 'package:test123/core/services/firebase_services.dart';
import 'package:test123/core/widgets/theme_data.dart';

import 'package:test123/features/auth/data/repo/auth_repo.dart';
import 'package:test123/features/auth/presentaion/cubit/auth_cubit.dart';
import 'package:test123/features/auth/presentaion/screen/Signin.dart';
import 'package:test123/features/auth/presentaion/screen/Signup.dart';

import 'package:test123/features/community/data/repo/community_repo.dart';
import 'package:test123/features/community/presentaion/cubit/community_cubit.dart';

import 'package:test123/features/home/data/repo/plant_repo.dart';
import 'package:test123/features/home/presntaion/cubit/camera_cubit.dart';
import 'package:test123/features/home/presntaion/screens/HomeScreen.dart';

import 'package:test123/splach_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart'; // أضف هذا

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        /// Auth
        BlocProvider(
          create: (_) => AuthCubit(
            AuthRepo(
              FirebaseServices(
                FirebaseAuth.instance,
                FirebaseFirestore.instance,
              ),
            ),
          ),
        ),

        /// Theme
        BlocProvider(
          create: (_) => ThemeCubit()..loadTheme(),
        ),

        /// Language - أضف هذا
        BlocProvider(
          create: (_) => LanguageCubit(),
        ),

        /// Camera
        BlocProvider(
          create: (_) => CameraCubit(
            PlantRepo(
              FirebaseFirestore.instance,
              FirebaseAuth.instance,
            ),
          ),
        ),

        /// Community
        BlocProvider(
          create: (_) => CommunityCubit(
            CommunityRepo(
              FirebaseFirestore.instance,
              FirebaseAuth.instance,
            ),
          ),
        ),
      ],

      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, languageState) {
          return BlocBuilder<ThemeCubit, bool>(
            builder: (context, isDark) {
              return MaterialApp(
                title: 'Plant Identifier',
                debugShowCheckedModeBanner: false,

                // إعدادات اللغة
                locale: languageState.locale,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('en'),
                  Locale('ar'),
                ],

                // إعدادات الثيم
            /*     theme: Styles.themeData(
              isDarkTheme: isDark, context: context),*/
                theme: ThemeData.light(),
                darkTheme: ThemeData.dark(),
               themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

                routes: {
                  '/splach': (context) => const SplashScreen(),
                  "/login": (context) => const LoginScreen(),
                  "/signup": (context) => const SignUpScreen(),
                  "/Home": (context) => const HomeScreen(),
                },

                home: const SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}