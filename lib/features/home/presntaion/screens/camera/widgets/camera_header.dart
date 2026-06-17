import 'package:flutter/material.dart';

/// Camera Screen Header Widget
/// Shows the main title and instructions
class CameraHeader extends StatelessWidget {
  const CameraHeader({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xff7fbf73);
    const darkGreen = Color(0xff2d4a27);

    return Column(
      children: [
        // Icon Container
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: primaryGreen.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 5,
              )
            ],
          ),
          child: const Icon(
            Icons.eco_rounded,
            size: 100,
            color: primaryGreen,
          ),
        ),

        const SizedBox(height: 30),

        // Title
        const Text(
          "Plant Guard",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: darkGreen,
          ),
        ),

        const SizedBox(height: 10),

        // Subtitle
        const Text(
          "Take a photo of a plant to identify it\nand get care tips instantly.",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 15,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
