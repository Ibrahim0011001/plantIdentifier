import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:plantidentifier/core/cubit/theme_cubit.dart';
import 'package:plantidentifier/core/routing/router_generation_config.dart';
import 'package:plantidentifier/core/services/firebase_services.dart';
import 'package:plantidentifier/core/widgets/theme_data.dart';

import 'package:plantidentifier/features/auth/data/repo/auth_repo.dart';
import 'package:plantidentifier/features/auth/presentaion/cubit/auth_cubit.dart';

import 'package:plantidentifier/features/community/data/repo/community_repo.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';

import 'package:plantidentifier/features/home/data/repo/plant_repo.dart';
import 'package:plantidentifier/features/home/presntaion/cubit/camera_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  await Supabase.initialize(
    url: 'https://pikjspgfwqyakjuhqwkm.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBpa2pzcGdmd3F5YWtqdWhxd2ttIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc3OTg1MDksImV4cCI6MjA5MzM3NDUwOX0.136JuqYA0trgxiFQPCkA98XtqRjiR7VP19SDomTQOis',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (_) => AuthCubit(
                AuthRepo(
                  FirebaseServices(
                    FirebaseAuth.instance,
                    FirebaseFirestore.instance,
                  ),
                ),
              ),
        ),

        // Theme BLoC
        BlocProvider(create: (_) => ThemeCubit()..loadTheme()),

        // Camera BLoC
        BlocProvider(
          create:
              (_) => CameraCubit(
                PlantRepo(FirebaseFirestore.instance, FirebaseAuth.instance),
              ),
        ),

        // Community BLoC
        BlocProvider(
          create:
              (_) => CommunityCubit(
                CommunityRepo(
                  FirebaseFirestore.instance,
                  FirebaseAuth.instance,
                ),
              ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDark) {
          return MaterialApp.router(
            routerConfig: RouterGenerationConfig.goRouter,
            title: 'Plant Guard',
            debugShowCheckedModeBanner: false,

            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: Styles.themeData(isDarkTheme: false, context: context),
            darkTheme: Styles.themeData(isDarkTheme: true, context: context),
            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          );
        },
      ),
    );
  }
}

