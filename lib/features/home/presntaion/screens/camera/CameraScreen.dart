
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plantidentifier/core/core.dart';

import 'package:plantidentifier/features/home/presntaion/screens/result/result_screen.dart';
import 'package:plantidentifier/features/home/presntaion/screens/camera/widgets/camera_header.dart';
import 'package:plantidentifier/features/home/presntaion/screens/camera/widgets/camera_action_button.dart';
import 'package:plantidentifier/features/home/presntaion/screens/camera/widgets/loading_overlay.dart';

import '../../cubit/camera_cubit.dart';
import '../../cubit/camera_state.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        },
        builder: (context, state) {
          final isLoading = state is CameraLoading;
          return Stack(
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 50,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const CameraHeader(),
                        const SizedBox(height: 100),
                        _buildActionButtons(context, isLoading),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
              LoadingOverlay(isVisible: isLoading),
            ],
          );
        },
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, bool isLoading) {
    return Column(
      children: [
        CameraActionButton(
          label: "USE CAMERA",
          icon: Icons.camera_alt_rounded,
          color: AppColors.primaryGreen,
          isLoading: isLoading,
          onPressed:
              () => context.read<CameraCubit>().pickImage(ImageSource.camera),
        ),
        const SizedBox(height: 16),
        CameraActionButton(
          label: "UPLOAD FROM GALLERY",
          icon: Icons.photo_library_rounded,
          color: AppColors.primaryGreen,
          isLoading: isLoading,
          onPressed:
              () => context.read<CameraCubit>().pickImage(ImageSource.gallery),
        ),
      ],
    );
  }
}

