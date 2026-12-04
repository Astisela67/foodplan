import 'package:flutter/material.dart';

/// Foto bahan makanan dari assets/images/ingredients/<nama_bahan>.jpg
/// (contoh: "Bawang Putih" -> bawang_putih.jpg). Kalau file tidak ada,
/// tampil ikon sebagai pengganti.
class IngredientImage extends StatelessWidget {
  final String name;
  final double size;
  final double radius;

  const IngredientImage({
    super.key,
    required this.name,
    this.size = 60,
    this.radius = 12,
  });

  String get imagePath {
    final fileName = name
        .toLowerCase()
        .trim()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return 'assets/images/ingredients/$fileName.jpg';
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: size,
        height: size,
        color: Colors.grey.shade100,
        child: Image.asset(
          imagePath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.restaurant,
            size: size * 0.5,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
