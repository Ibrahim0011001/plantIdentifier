import 'package:flutter/material.dart';


class LoadingOverlay extends StatelessWidget {
  final bool isVisible;

  const LoadingOverlay({
    super.key,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    const primaryGreen = Color(0xff7fbf73);

    return Container(
      color: Colors.black26,
      child: const Center(
        child: Card(
          elevation: 5,
          shape: CircleBorder(),
          child: Padding(
            padding: EdgeInsets.all(15),
            child: CircularProgressIndicator(color: primaryGreen),
          ),
        ),
      ),
    );
  }
}
