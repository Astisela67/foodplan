
import 'package:flutter/material.dart';

class IngredientImage extends StatelessWidget {
  final String name;
  final double size;

  const IngredientImage({
    super.key,
    required this.name,
    this.size = 60,
  });

  String get imagePath {
    final fileName = name
        .toLowerCase()
        .trim()
        .replaceAll(' ', '_');

    return 'assets/images/ingredients/$fileName.jpg';
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: size,
        height: size,
        color: Colors.grey.shade100,
        child: Image.asset(
          imagePath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.restaurant,
              size: size * 0.5,
              color: Colors.grey,
            );
          },
        ),
      ),
    );
  }
}
