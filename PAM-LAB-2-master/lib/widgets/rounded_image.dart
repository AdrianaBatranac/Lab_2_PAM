import 'package:flutter/material.dart';

class RoundedImage extends StatelessWidget {
  final String assetPath;
  final double width;
  final double height;
  final double radius;
  final BoxFit fit;

  const RoundedImage(
      this.assetPath, {
        super.key,
        required this.width,
        required this.height,
        this.radius = 5,
        this.fit = BoxFit.cover,
      });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        assetPath,
        width: width,
        height: height,
        fit: fit,
      ),
    );
  }
}
