/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../cubit/camera_cubit.dart';
import '../../cubit/camera_state.dart';
import 'result_screen.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Plant Identifier"),
        backgroundColor: Colors.green[700],
      ),
      body: BlocConsumer<CameraCubit, CameraState>(
        listener: (context, state) {
          if (state is CameraSuccess) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ResultScreen(result: state.result),
              ),
            );
          }

          if (state is CameraError) {
          log(state.message);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is CameraLoading;

          return Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.eco,
                        size: 80,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Identify Plants Easily",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 40),

                      /// 📸 Camera Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.camera_alt),
                          label: const Text("Use Camera"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: isLoading
                              ? null
                              : () => context
                                  .read<CameraCubit>()
                                  .pickImage(ImageSource.camera),
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// 🖼 Gallery Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.upload),
                          label: const Text("Upload Image"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[700],
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: isLoading
                              ? null
                              : () => context
                                  .read<CameraCubit>()
                                  .pickImage(ImageSource.gallery),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// 🔄 Loading Overlay
              if (isLoading)
                Container(
                  color: Colors.black.withOpacity(0.4),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}*/

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test123/features/home/presntaion/screens/pages/result_screen.dart';
import '../../cubit/camera_cubit.dart';
import '../../cubit/camera_state.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   //   appBar: AppBar(title: const Text("Plant Identifier"), backgroundColor: Colors.green[700]),
      body: BlocConsumer<CameraCubit, CameraState>(
        listener: (context, state) {
          if (state is CameraSuccess) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ResultScreen(result: state.result)),
            );
          }

          if (state is CameraError) {
            log(state.message);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is CameraLoading;
          return Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.eco, size: 80, color: Colors.green),
                      const SizedBox(height: 20),
                      const Text("Identify Plants Easily", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 40),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.camera_alt),
                          label: const Text("Use Camera"),
                          onPressed: isLoading ? null : () => context.read<CameraCubit>().pickImage(ImageSource.camera),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: const EdgeInsets.symmetric(vertical: 14)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.upload),
                          label: const Text("Upload Image"),
                          onPressed: isLoading ? null : () => context.read<CameraCubit>().pickImage(ImageSource.gallery),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[700], padding: const EdgeInsets.symmetric(vertical: 14)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (isLoading)
                // ignore: deprecated_member_use
                Container(color: Colors.black.withOpacity(0.4), child: const Center(child: CircularProgressIndicator())),
            ],
          );
        },
      ),
    );
  }
}
