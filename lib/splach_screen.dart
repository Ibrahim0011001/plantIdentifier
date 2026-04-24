import 'dart:async';

import 'package:flutter/material.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/login');

      // غير /home حسب أول شاشة عندك
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [
              Color(0xFF2E7D32), // أخضر غامق

              Color(0xFF66BB6A), // أخضر فاتح
            ],
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(Icons.eco, size: 100, color: Colors.white),

            const SizedBox(height: 20),

            const Text(
              'Plant Identifier 🌱',

              style: TextStyle(
                fontSize: 32,

                fontWeight: FontWeight.bold,

                color: Colors.white,

                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Identify • Protect • Stay Safe',

              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),

            const SizedBox(height: 40),

            const CircularProgressIndicator(
              color: Colors.white,

              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}
// splach_screen.dart

