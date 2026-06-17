import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageField extends StatelessWidget {
  const ImageField({
    super.key,
    required this.controller,
    required this.onRefresh,
  });

  final TextEditingController controller;
  final VoidCallback onRefresh;

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(
      source: source,
    );

    if (pickedFile != null) {
      controller.text = pickedFile.path;

      onRefresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: controller.text.isEmpty
                      ? "Pick an image"
                      : "Image selected",

                  border: const OutlineInputBorder(),

                  prefixIcon: controller.text.isNotEmpty
                      ? const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        )
                      : const Icon(Icons.image),
                ),
              ),
            ),

            // Gallery
            IconButton(
              icon: const Icon(
                Icons.photo_library,
                color: Colors.green,
              ),
              onPressed: () => pickImage(ImageSource.gallery),
            ),

            // Camera
            IconButton(
              icon: const Icon(
                Icons.camera_alt,
                color: Colors.green,
              ),
              onPressed: () => pickImage(ImageSource.camera),
            ),
          ],
        ),

        // Preview
        if (controller.text.isNotEmpty) ...[
          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(12),

            child: Image.file(
              File(controller.text),
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ],
    );
  }
}