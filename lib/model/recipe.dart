import 'package:flutter/material.dart';

const List<String> mealTypes = ['Sarapan', 'Makan Siang', 'Makan Malam'];
const Map<String, String> mealTimes = {
  'Sarapan': '07.00',
  'Makan Siang': '12.00',
  'Makan Malam': '19.00',
};
const List<String> shoppingCategories = ['Sayuran', 'Protein', 'Karbohidrat', 'Buah', 'Lainnya'];
const List<String> goalOptions = [
  'Hidup Sehat',
  'Menurunkan Berat Badan',
  'Menaikkan Berat Badan',
  'Menjaga Berat Badan',
];

Color categoryColor(String c) {
  switch (c) {
    case 'Sayuran':
      return const Color(0xFFA5D6A7);
    case 'Protein':
      return const Color(0xFFEF9A9A);
    case 'Karbohidrat':
      return const Color(0xFFFFE082);
    case 'Buah':
      return const Color(0xFFFFCC80);
    default:
      return const Color(0xFFE0E0E0);
  }
}

String formatQty(double amount, String unit) {
  final s = amount % 1 == 0 ? amount.toInt().toString() : amount.toStringAsFixed(1);
  return '$s $unit';
}

class Ingredient {
  final String name;
  final double amount;
  final String unit;
  final String category;
  const Ingredient(this.name, this.amount, this.unit, this.category);
}

class Recipe {
  final String id;
  final String name;
  final String category;
  final String description;
  final int time;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  final double rating;
  final Color color;
  final bool vegetarian;
  final List<Ingredient> ingredients;
  final List<String> steps;

  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.time,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.rating,
    required this.color,
    required this.vegetarian,
    required this.ingredients,
    required this.steps,
  });

  /// Lokasi foto: assets/images/<id>.jpg (contoh: assets/images/r1.jpg)
  String get imagePath => 'assets/images/$id.jpg';
}

Recipe? recipeById(String id) {
  for (final r in allRecipes) {
    if (r.id == id) return r;
  }
  return null;
}

const List<Recipe> allRecipes = [
  // ---------------- SARAPAN ----------------
  Recipe(
    id: 'r1', name: 'Oatmeal Buah', category: 'Sarapan', time: 15, calories: 320,
    protein: 10, carbs: 54, fat: 7, rating: 4.8, color: Color(0xFFFFE082), vegetarian: true,
    description: 'Sarapan hangat kaya serat dengan potongan pisang dan madu alami.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Madu', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Panaskan susu hingga hampir mendidih.',
      'Masukkan oatmeal, aduk dan masak 5 menit hingga mengental.',
      'Tuang ke mangkuk, tambahkan irisan pisang dan madu.',
    ],
  ),
  Recipe(
    id: 'r2', name: 'Telur Orak-arik & Roti Gandum', category: 'Sarapan', time: 10, calories: 350,
    protein: 18, carbs: 30, fat: 16, rating: 4.6, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Sarapan tinggi protein yang cepat dibuat.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Mentega', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Kocok telur dengan sedikit garam dan lada.',
      'Panaskan mentega, masak telur sambil diaduk hingga matang.',
      'Sajikan dengan roti gandum panggang dan irisan tomat.',
    ],
  ),
  Recipe(
    id: 'r3', name: 'Smoothie Bowl Pisang', category: 'Sarapan', time: 10, calories: 280,
    protein: 8, carbs: 52, fat: 5, rating: 4.5, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Mangkuk smoothie segar dengan granola dan stroberi.',
    ingredients: [
      Ingredient('Pisang', 2, 'buah', 'Buah'),
      Ingredient('Yogurt', 150, 'gr', 'Lainnya'),
      Ingredient('Granola', 30, 'gr', 'Karbohidrat'),
      Ingredient('Stroberi', 5, 'buah', 'Buah'),
    ],
    steps: [
      'Blender pisang beku dan yogurt hingga kental.',
      'Tuang ke mangkuk.',
      'Taburi granola dan irisan stroberi.',
    ],
  ),
  Recipe(
    id: 'r4', name: 'Bubur Ayam Sehat', category: 'Sarapan', time: 25, calories: 380,
    protein: 22, carbs: 50, fat: 9, rating: 4.4, color: Color(0xFFFFE0B2), vegetarian: false,
    description: 'Bubur nasi merah dengan suwiran ayam rebus rendah lemak.',
    ingredients: [
      Ingredient('Nasi Merah', 100, 'gr', 'Karbohidrat'),
      Ingredient('Dada Ayam', 100, 'gr', 'Protein'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Rebus ayam dengan bawang putih, lalu suwir-suwir.',
      'Masak nasi merah dengan air kaldu hingga menjadi bubur.',
      'Sajikan dengan suwiran ayam dan irisan daun bawang.',
    ],
  ),
  Recipe(
    id: 'r13', name: 'Nasi Goreng Sayur Telur', category: 'Sarapan', time: 20, calories: 380,
    protein: 16, carbs: 52, fat: 12, rating: 4.3, color: Color(0xFFFFE082), vegetarian: true,
    description: 'Nasi goreng nasi merah dengan wortel, buncis, dan telur.',
    ingredients: [
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Buncis', 50, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang putih hingga harum.',
      'Masukkan wortel dan buncis, masak hingga setengah matang.',
      'Tambahkan nasi dan telur, aduk rata hingga matang.',
    ],
  ),
  Recipe(
    id: 'r14', name: 'Roti Panggang Alpukat', category: 'Sarapan', time: 10, calories: 325,
    protein: 9, carbs: 32, fat: 18, rating: 4.6, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Roti gandum panggang dengan alpukat tumbuk dan telur rebus.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Alpukat', 1, 'buah', 'Buah'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
      Ingredient('Jeruk Nipis', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Panggang roti gandum hingga renyah.',
      'Tumbuk alpukat dengan perasan jeruk nipis dan garam.',
      'Oleskan ke roti, tambahkan irisan telur rebus.',
    ],
  ),
  Recipe(
    id: 'r15', name: 'Yogurt Granola Buah', category: 'Sarapan', time: 5, calories: 270,
    protein: 10, carbs: 42, fat: 7, rating: 4.6, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Yogurt segar dengan granola, stroberi, dan madu.',
    ingredients: [
      Ingredient('Yogurt', 150, 'gr', 'Lainnya'),
      Ingredient('Granola', 40, 'gr', 'Karbohidrat'),
      Ingredient('Stroberi', 5, 'buah', 'Buah'),
      Ingredient('Madu', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Tuang yogurt ke mangkuk.',
      'Tambahkan irisan stroberi.',
      'Taburi granola dan siram madu.',
    ],
  ),
  Recipe(
    id: 'r16', name: 'Pancake Pisang Oat', category: 'Sarapan', time: 20, calories: 295,
    protein: 11, carbs: 45, fat: 8, rating: 4.8, color: Color(0xFFFFE0B2), vegetarian: true,
    description: 'Pancake sehat dari oat dan pisang tanpa tepung terigu.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
      Ingredient('Susu', 50, 'ml', 'Lainnya'),
    ],
    steps: [
      'Haluskan pisang, campur dengan oatmeal, telur, dan susu.',
      'Panaskan teflon anti lengket, tuang adonan.',
      'Masak kedua sisi hingga kecokelatan.',
    ],
  ),
  Recipe(
    id: 'r17', name: 'Lontong Sayur Tahu', category: 'Sarapan', time: 30, calories: 335,
    protein: 14, carbs: 50, fat: 9, rating: 4.3, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Lontong dengan kuah sayur labu siam dan tahu.',
    ingredients: [
      Ingredient('Lontong', 2, 'potong', 'Karbohidrat'),
      Ingredient('Tahu', 2, 'potong', 'Protein'),
      Ingredient('Labu Siam', 100, 'gr', 'Sayuran'),
      Ingredient('Santan', 50, 'ml', 'Lainnya'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang putih, tambahkan air dan santan.',
      'Masukkan labu siam dan tahu, masak hingga empuk.',
      'Sajikan kuah sayur bersama lontong.',
    ],
  ),
  Recipe(
    id: 'r18', name: 'Omelet Sayuran', category: 'Sarapan', time: 10, calories: 235,
    protein: 17, carbs: 8, fat: 15, rating: 4.4, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Omelet lembut berisi tomat, bayam, dan bawang bombay.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Bayam', 1, 'ikat', 'Sayuran'),
      Ingredient('Bawang Bombay', 1, 'buah', 'Sayuran'),
      Ingredient('Mentega', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Kocok telur dengan garam dan lada.',
      'Tumis bawang bombay, tomat, dan bayam sebentar.',
      'Tuang telur, lipat saat setengah matang.',
    ],
  ),
  Recipe(
    id: 'r19', name: 'Ubi Rebus & Telur Rebus', category: 'Sarapan', time: 20, calories: 300,
    protein: 12, carbs: 40, fat: 10, rating: 4.6, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Sarapan sederhana, mengenyangkan, dan rendah lemak.',
    ingredients: [
      Ingredient('Ubi Jalar', 200, 'gr', 'Karbohidrat'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Timun', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Rebus ubi jalar hingga empuk.',
      'Rebus telur selama 8 menit.',
      'Sajikan dengan irisan timun.',
    ],
  ),
  Recipe(
    id: 'r20', name: 'Overnight Oats Apel', category: 'Sarapan', time: 5, calories: 285,
    protein: 9, carbs: 46, fat: 7, rating: 4.6, color: Color(0xFFE1BEE7), vegetarian: true,
    description: 'Oat direndam semalam dengan susu, apel, dan kayu manis.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Apel', 1, 'buah', 'Buah'),
      Ingredient('Kayu Manis', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Campur oatmeal dan susu dalam wadah, simpan di kulkas semalam.',
      'Pagi hari, tambahkan potongan apel.',
      'Taburi kayu manis dan sajikan dingin.',
    ],
  ),
  Recipe(
    id: 'r21', name: 'Sandwich Tuna Gandum', category: 'Sarapan', time: 10, calories: 290,
    protein: 22, carbs: 32, fat: 8, rating: 4.7, color: Color(0xFFFFE082), vegetarian: false,
    description: 'Sandwich roti gandum isi tuna, selada, dan tomat.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Tuna Kaleng', 80, 'gr', 'Protein'),
      Ingredient('Selada', 30, 'gr', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Yogurt', 2, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Tiriskan tuna, campur dengan yogurt.',
      'Susun selada, tomat, dan tuna di atas roti.',
      'Tutup dengan roti kedua dan potong.',
    ],
  ),
  Recipe(
    id: 'r22', name: 'Bubur Kacang Hijau', category: 'Sarapan', time: 40, calories: 285,
    protein: 12, carbs: 48, fat: 5, rating: 4.6, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Bubur kacang hijau hangat dengan santan dan gula aren.',
    ingredients: [
      Ingredient('Kacang Hijau', 80, 'gr', 'Karbohidrat'),
      Ingredient('Santan', 50, 'ml', 'Lainnya'),
      Ingredient('Gula Aren', 1, 'sdm', 'Lainnya'),
      Ingredient('Jahe', 1, 'ruas', 'Lainnya'),
    ],
    steps: [
      'Rebus kacang hijau dengan jahe hingga empuk.',
      'Tambahkan gula aren dan aduk.',
      'Masukkan santan, masak sebentar lalu angkat.',
    ],
  ),
  Recipe(
    id: 'r23', name: 'Smoothie Hijau Bayam Pisang', category: 'Sarapan', time: 5, calories: 210,
    protein: 6, carbs: 40, fat: 3, rating: 4.7, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Smoothie hijau segar dari bayam, pisang, dan susu.',
    ingredients: [
      Ingredient('Bayam', 1, 'ikat', 'Sayuran'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Madu', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Cuci bayam hingga bersih.',
      'Masukkan semua bahan ke blender.',
      'Blender hingga halus dan sajikan.',
    ],
  ),
  Recipe(
    id: 'r24', name: 'Tahu Scramble', category: 'Sarapan', time: 15, calories: 250,
    protein: 16, carbs: 20, fat: 12, rating: 4.7, color: Color(0xFFFFE0B2), vegetarian: true,
    description: 'Orak-arik tahu berbumbu kunyit dengan roti gandum.',
    ingredients: [
      Ingredient('Tahu', 3, 'potong', 'Protein'),
      Ingredient('Kunyit', 1, 'ruas', 'Lainnya'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Roti Gandum', 1, 'lembar', 'Karbohidrat'),
    ],
    steps: [
      'Hancurkan tahu, tumis dengan kunyit parut.',
      'Tambahkan tomat dan daun bawang.',
      'Sajikan dengan roti gandum panggang.',
    ],
  ),
  Recipe(
    id: 'r25', name: 'Mangkuk Pepaya Yogurt', category: 'Sarapan', time: 5, calories: 210,
    protein: 8, carbs: 36, fat: 4, rating: 4.7, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Pepaya segar dengan yogurt dan biji chia.',
    ingredients: [
      Ingredient('Pepaya', 200, 'gr', 'Buah'),
      Ingredient('Yogurt', 100, 'gr', 'Lainnya'),
      Ingredient('Chia Seed', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Potong dadu pepaya.',
      'Tuang yogurt di atasnya.',
      'Taburi biji chia.',
    ],
  ),
  Recipe(
    id: 'r26', name: 'Kentang Panggang Telur', category: 'Sarapan', time: 25, calories: 290,
    protein: 15, carbs: 35, fat: 10, rating: 4.6, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Kentang panggang dengan telur orak-arik dan daun bawang.',
    ingredients: [
      Ingredient('Kentang', 2, 'buah', 'Karbohidrat'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Mentega', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Panggang kentang hingga empuk.',
      'Buat telur orak-arik dengan mentega.',
      'Belah kentang, isi telur dan taburi daun bawang.',
    ],
  ),
  Recipe(
    id: 'r27', name: 'Wrap Telur Sayur', category: 'Sarapan', time: 15, calories: 300,
    protein: 16, carbs: 34, fat: 11, rating: 4.4, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Tortilla gandum isi telur, selada, tomat, dan timun.',
    ingredients: [
      Ingredient('Tortilla Gandum', 1, 'lembar', 'Karbohidrat'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Selada', 30, 'gr', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Timun', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Buat telur dadar tipis.',
      'Letakkan telur, selada, tomat, dan timun di atas tortilla.',
      'Gulung rapat dan potong dua.',
    ],
  ),
  Recipe(
    id: 'r28', name: 'Bubur Oat Ayam', category: 'Sarapan', time: 20, calories: 320,
    protein: 24, carbs: 40, fat: 7, rating: 4.6, color: Color(0xFFE1BEE7), vegetarian: false,
    description: 'Bubur oat gurih dengan suwiran ayam dan wortel.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Dada Ayam', 100, 'gr', 'Protein'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
    ],
    steps: [
      'Rebus ayam hingga matang, suwir-suwir.',
      'Masak oatmeal dengan kaldu dan wortel parut.',
      'Sajikan dengan ayam suwir dan daun bawang.',
    ],
  ),
  Recipe(
    id: 'r29', name: 'Roti Bakar Selai Kacang Pisang', category: 'Sarapan', time: 8, calories: 360,
    protein: 12, carbs: 46, fat: 14, rating: 4.3, color: Color(0xFFFFE082), vegetarian: true,
    description: 'Roti gandum bakar dengan selai kacang dan irisan pisang.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Selai Kacang', 1, 'sdm', 'Lainnya'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Panggang roti gandum.',
      'Oleskan selai kacang.',
      'Susun irisan pisang di atasnya.',
    ],
  ),
  Recipe(
    id: 'r30', name: 'Dadar Jagung', category: 'Sarapan', time: 20, calories: 260,
    protein: 12, carbs: 28, fat: 11, rating: 4.8, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Dadar jagung renyah dengan daun bawang.',
    ingredients: [
      Ingredient('Jagung', 1, 'buah', 'Sayuran'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
      Ingredient('Tepung Beras', 2, 'sdm', 'Karbohidrat'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
    ],
    steps: [
      'Serut jagung dan campur dengan telur serta tepung beras.',
      'Tambahkan daun bawang iris dan garam.',
      'Goreng sedikit minyak hingga kecokelatan.',
    ],
  ),
  Recipe(
    id: 'r31', name: 'Nasi Tempe Orek', category: 'Sarapan', time: 20, calories: 355,
    protein: 16, carbs: 50, fat: 10, rating: 4.5, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Nasi merah dengan tempe orek manis gurih.',
    ingredients: [
      Ingredient('Tempe', 100, 'gr', 'Protein'),
      Ingredient('Nasi Merah', 100, 'gr', 'Karbohidrat'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Potong dadu tempe dan goreng sebentar.',
      'Tumis bawang putih, masukkan tempe dan kecap.',
      'Sajikan dengan nasi merah.',
    ],
  ),
  Recipe(
    id: 'r32', name: 'Soto Ayam Bening', category: 'Sarapan', time: 30, calories: 295,
    protein: 26, carbs: 32, fat: 7, rating: 4.8, color: Color(0xFFFFE0B2), vegetarian: false,
    description: 'Soto kuah bening dengan ayam suwir, soun, dan tauge.',
    ingredients: [
      Ingredient('Dada Ayam', 120, 'gr', 'Protein'),
      Ingredient('Soun', 30, 'gr', 'Karbohidrat'),
      Ingredient('Tauge', 50, 'gr', 'Sayuran'),
      Ingredient('Seledri', 1, 'batang', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Rebus ayam dengan bawang putih, suwir dagingnya.',
      'Seduh soun dan tauge.',
      'Tuang kuah panas, tambahkan ayam dan seledri.',
    ],
  ),
  Recipe(
    id: 'r33', name: 'Oatmeal Cokelat Kacang', category: 'Sarapan', time: 8, calories: 310,
    protein: 11, carbs: 44, fat: 10, rating: 4.7, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Oatmeal dengan kakao dan almond cincang.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Kakao Bubuk', 1, 'sdt', 'Lainnya'),
      Ingredient('Kacang Almond', 15, 'gr', 'Lainnya'),
    ],
    steps: [
      'Masak oatmeal dengan susu.',
      'Aduk kakao bubuk hingga rata.',
      'Taburi almond cincang.',
    ],
  ),
  Recipe(
    id: 'r34', name: 'Telur Rebus & Salad Buah', category: 'Sarapan', time: 15, calories: 230,
    protein: 10, carbs: 30, fat: 8, rating: 4.7, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Telur rebus dengan salad melon dan jeruk.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Melon', 150, 'gr', 'Buah'),
      Ingredient('Jeruk', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Rebus telur 8 menit, kupas.',
      'Potong melon dan jeruk.',
      'Sajikan bersama.',
    ],
  ),
  Recipe(
    id: 'r35', name: 'Kolak Pisang Ubi', category: 'Sarapan', time: 25, calories: 295,
    protein: 4, carbs: 58, fat: 5, rating: 4.3, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Kolak hangat pisang dan ubi dengan santan.',
    ingredients: [
      Ingredient('Pisang', 2, 'buah', 'Buah'),
      Ingredient('Ubi Jalar', 100, 'gr', 'Karbohidrat'),
      Ingredient('Santan', 50, 'ml', 'Lainnya'),
      Ingredient('Gula Aren', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Rebus gula aren dengan air hingga larut.',
      'Masukkan ubi, masak hingga empuk.',
      'Tambahkan pisang dan santan, masak sebentar.',
    ],
  ),
  Recipe(
    id: 'r36', name: 'Pancake Gandum Stroberi', category: 'Sarapan', time: 20, calories: 305,
    protein: 10, carbs: 48, fat: 8, rating: 4.4, color: Color(0xFFE1BEE7), vegetarian: true,
    description: 'Pancake gandum lembut dengan stroberi segar.',
    ingredients: [
      Ingredient('Tepung Gandum', 50, 'gr', 'Karbohidrat'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
      Ingredient('Susu', 80, 'ml', 'Lainnya'),
      Ingredient('Stroberi', 5, 'buah', 'Buah'),
    ],
    steps: [
      'Campur tepung, telur, dan susu hingga halus.',
      'Masak adonan di teflon kedua sisi.',
      'Sajikan dengan irisan stroberi.',
    ],
  ),
  Recipe(
    id: 'r37', name: 'Sup Makaroni Ayam', category: 'Sarapan', time: 25, calories: 305,
    protein: 20, carbs: 38, fat: 8, rating: 4.9, color: Color(0xFFFFE082), vegetarian: false,
    description: 'Sup makaroni hangat dengan ayam dan wortel.',
    ingredients: [
      Ingredient('Makaroni', 40, 'gr', 'Karbohidrat'),
      Ingredient('Dada Ayam', 80, 'gr', 'Protein'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Seledri', 1, 'batang', 'Sayuran'),
      Ingredient('Susu', 50, 'ml', 'Lainnya'),
    ],
    steps: [
      'Rebus ayam dan suwir.',
      'Masak makaroni dan wortel dalam kaldu.',
      'Tambahkan susu, ayam, dan seledri.',
    ],
  ),
  Recipe(
    id: 'r38', name: 'Nasi Merah Telur Ceplok Bayam', category: 'Sarapan', time: 15, calories: 340,
    protein: 17, carbs: 46, fat: 10, rating: 4.9, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Nasi merah dengan telur ceplok dan tumis bayam.',
    ingredients: [
      Ingredient('Nasi Merah', 120, 'gr', 'Karbohidrat'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Bayam', 1, 'ikat', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Tumis bayam dengan bawang putih.',
      'Ceplok telur dengan sedikit minyak.',
      'Sajikan bersama nasi merah.',
    ],
  ),
  Recipe(
    id: 'r101', name: 'Oatmeal Pisang Kayu Manis', category: 'Sarapan', time: 10, calories: 395,
    protein: 13, carbs: 70, fat: 7, rating: 4.4, color: Color(0xFFFFE082), vegetarian: true,
    description: 'Oatmeal Pisang Kayu Manis berbahan oatmeal, susu dan pisang; lembut dan mengenyangkan.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Kayu Manis', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Masak oatmeal dengan air atau susu hingga lembut dan mengental.',
      'Tambahkan susu dan pisang dan aduk hingga matang.',
      'Sajikan selagi hangat.',
    ],
  ),
  Recipe(
    id: 'r102', name: 'Oatmeal Stroberi Madu', category: 'Sarapan', time: 10, calories: 375,
    protein: 13, carbs: 65, fat: 7, rating: 4.5, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Oatmeal Stroberi Madu berbahan oatmeal, susu dan stroberi; lembut dan mengenyangkan.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Stroberi', 5, 'buah', 'Buah'),
      Ingredient('Madu', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Masak oatmeal dengan air atau susu hingga lembut dan mengental.',
      'Tambahkan susu dan stroberi dan aduk hingga matang.',
      'Sajikan selagi hangat.',
    ],
  ),
  Recipe(
    id: 'r103', name: 'Oatmeal Apel Almond', category: 'Sarapan', time: 12, calories: 465,
    protein: 15, carbs: 68, fat: 15, rating: 4.5, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Oatmeal Apel Almond berbahan oatmeal, susu dan apel; lembut dan mengenyangkan.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Apel', 1, 'buah', 'Buah'),
      Ingredient('Kacang Almond', 15, 'gr', 'Lainnya'),
    ],
    steps: [
      'Masak oatmeal dengan air atau susu hingga lembut dan mengental.',
      'Tambahkan susu, apel dan kacang almond dan aduk hingga matang.',
      'Sajikan selagi hangat.',
    ],
  ),
  Recipe(
    id: 'r104', name: 'Oatmeal Mangga Yogurt', category: 'Sarapan', time: 5, calories: 370,
    protein: 12, carbs: 67, fat: 6, rating: 4.4, color: Color(0xFFFFE0B2), vegetarian: true,
    description: 'Oatmeal Mangga Yogurt berbahan oatmeal, yogurt dan mangga; disiapkan semalam, praktis untuk pagi hari.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Yogurt', 100, 'gr', 'Lainnya'),
      Ingredient('Mangga', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Campurkan oatmeal dan yogurt dalam wadah tertutup.',
      'Simpan di kulkas semalam.',
      'Pagi hari tambahkan mangga dan sajikan dingin.',
    ],
  ),
  Recipe(
    id: 'r105', name: 'Overnight Oats Blueberry Chia', category: 'Sarapan', time: 5, calories: 365,
    protein: 14, carbs: 52, fat: 11, rating: 4.4, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Overnight Oats Blueberry Chia berbahan oatmeal, susu dan blueberry; disiapkan semalam, praktis untuk pagi hari.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Blueberry', 50, 'gr', 'Buah'),
      Ingredient('Chia Seed', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Campurkan oatmeal dan susu dalam wadah tertutup.',
      'Simpan di kulkas semalam.',
      'Pagi hari tambahkan blueberry dan chia seed dan sajikan dingin.',
    ],
  ),
  Recipe(
    id: 'r106', name: 'Overnight Oats Pisang Cokelat', category: 'Sarapan', time: 5, calories: 385,
    protein: 13, carbs: 68, fat: 7, rating: 4.7, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Overnight Oats Pisang Cokelat berbahan oatmeal, susu dan pisang; disiapkan semalam, praktis untuk pagi hari.',
    ingredients: [
      Ingredient('Oatmeal', 50, 'gr', 'Karbohidrat'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Kakao Bubuk', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Campurkan oatmeal dan susu dalam wadah tertutup.',
      'Simpan di kulkas semalam.',
      'Pagi hari tambahkan pisang dan sajikan dingin.',
    ],
  ),
  Recipe(
    id: 'r107', name: 'Chia Pudding Mangga', category: 'Sarapan', time: 5, calories: 395,
    protein: 13, carbs: 50, fat: 16, rating: 4.8, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Chia Pudding Mangga berbahan chia seed, susu dan mangga; disiapkan semalam, praktis untuk pagi hari.',
    ingredients: [
      Ingredient('Chia Seed', 3, 'sdm', 'Lainnya'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Mangga', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Campurkan chia seed dan susu dalam wadah tertutup.',
      'Simpan di kulkas semalam.',
      'Pagi hari tambahkan mangga dan sajikan dingin.',
    ],
  ),
  Recipe(
    id: 'r108', name: 'Yogurt Parfait Kiwi', category: 'Sarapan', time: 5, calories: 275,
    protein: 10, carbs: 39, fat: 9, rating: 4.8, color: Color(0xFFE1BEE7), vegetarian: true,
    description: 'Yogurt Parfait Kiwi berbahan yogurt, granola dan kiwi; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Yogurt', 150, 'gr', 'Lainnya'),
      Ingredient('Granola', 30, 'gr', 'Karbohidrat'),
      Ingredient('Kiwi', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Siapkan yogurt, granola dan kiwi.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r109', name: 'Yogurt Parfait Stroberi Almond', category: 'Sarapan', time: 5, calories: 365,
    protein: 13, carbs: 40, fat: 17, rating: 4.6, color: Color(0xFFFFE082), vegetarian: true,
    description: 'Yogurt Parfait Stroberi Almond berbahan yogurt, granola dan stroberi; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Yogurt', 150, 'gr', 'Lainnya'),
      Ingredient('Granola', 30, 'gr', 'Karbohidrat'),
      Ingredient('Stroberi', 5, 'buah', 'Buah'),
      Ingredient('Kacang Almond', 15, 'gr', 'Lainnya'),
    ],
    steps: [
      'Siapkan yogurt, granola, stroberi dan kacang almond.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r110', name: 'Mangkuk Yogurt Pisang Madu', category: 'Sarapan', time: 5, calories: 340,
    protein: 9, carbs: 58, fat: 8, rating: 4.5, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Mangkuk Yogurt Pisang Madu berbahan yogurt, pisang dan chia seed; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Yogurt', 150, 'gr', 'Lainnya'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Madu', 1, 'sdm', 'Lainnya'),
      Ingredient('Chia Seed', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Siapkan yogurt, pisang dan chia seed.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r111', name: 'Smoothie Mangga Yogurt', category: 'Sarapan', time: 5, calories: 235,
    protein: 9, carbs: 39, fat: 5, rating: 4.4, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Smoothie Mangga Yogurt berbahan mangga, yogurt dan susu; segar dan siap dalam hitungan menit.',
    ingredients: [
      Ingredient('Mangga', 1, 'buah', 'Buah'),
      Ingredient('Yogurt', 100, 'gr', 'Lainnya'),
      Ingredient('Susu', 100, 'ml', 'Lainnya'),
    ],
    steps: [
      'Kupas dan potong mangga, yogurt dan susu.',
      'Masukkan semua bahan ke dalam blender.',
      'Blender hingga halus, sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r112', name: 'Smoothie Stroberi Pisang', category: 'Sarapan', time: 5, calories: 245,
    protein: 8, carbs: 44, fat: 4, rating: 4.9, color: Color(0xFFFFE0B2), vegetarian: true,
    description: 'Smoothie Stroberi Pisang berbahan stroberi, pisang dan susu; segar dan siap dalam hitungan menit.',
    ingredients: [
      Ingredient('Stroberi', 6, 'buah', 'Buah'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
    ],
    steps: [
      'Kupas dan potong stroberi, pisang dan susu.',
      'Masukkan semua bahan ke dalam blender.',
      'Blender hingga halus, sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r113', name: 'Smoothie Alpukat Cokelat', category: 'Sarapan', time: 5, calories: 405,
    protein: 9, carbs: 38, fat: 24, rating: 4.9, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Smoothie Alpukat Cokelat berbahan alpukat dan susu; segar dan siap dalam hitungan menit.',
    ingredients: [
      Ingredient('Alpukat', 1, 'buah', 'Buah'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Kakao Bubuk', 1, 'sdt', 'Lainnya'),
      Ingredient('Madu', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Kupas dan potong alpukat dan susu.',
      'Masukkan semua bahan ke dalam blender.',
      'Blender hingga halus, sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r114', name: 'Smoothie Pepaya Jeruk', category: 'Sarapan', time: 5, calories: 205,
    protein: 6, carbs: 38, fat: 3, rating: 4.7, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Smoothie Pepaya Jeruk berbahan pepaya, jeruk dan yogurt; segar dan siap dalam hitungan menit.',
    ingredients: [
      Ingredient('Pepaya', 150, 'gr', 'Buah'),
      Ingredient('Jeruk', 1, 'buah', 'Buah'),
      Ingredient('Yogurt', 100, 'gr', 'Lainnya'),
    ],
    steps: [
      'Kupas dan potong pepaya, jeruk dan yogurt.',
      'Masukkan semua bahan ke dalam blender.',
      'Blender hingga halus, sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r115', name: 'Smoothie Nanas Bayam', category: 'Sarapan', time: 5, calories: 140,
    protein: 6, carbs: 22, fat: 3, rating: 4.8, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Smoothie Nanas Bayam berbahan nanas, bayam dan yogurt; segar dan siap dalam hitungan menit.',
    ingredients: [
      Ingredient('Nanas', 100, 'gr', 'Buah'),
      Ingredient('Bayam', 0.5, 'ikat', 'Sayuran'),
      Ingredient('Yogurt', 100, 'gr', 'Lainnya'),
    ],
    steps: [
      'Kupas dan potong nanas, bayam dan yogurt.',
      'Masukkan semua bahan ke dalam blender.',
      'Blender hingga halus, sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r116', name: 'Smoothie Oat Pisang Kacang', category: 'Sarapan', time: 5, calories: 410,
    protein: 14, carbs: 57, fat: 14, rating: 4.3, color: Color(0xFFE1BEE7), vegetarian: true,
    description: 'Smoothie Oat Pisang Kacang berbahan oatmeal, pisang dan susu; segar dan siap dalam hitungan menit.',
    ingredients: [
      Ingredient('Oatmeal', 30, 'gr', 'Karbohidrat'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Susu', 150, 'ml', 'Lainnya'),
      Ingredient('Selai Kacang', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Kupas dan potong oatmeal, pisang, susu dan selai kacang.',
      'Masukkan semua bahan ke dalam blender.',
      'Blender hingga halus, sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r117', name: 'Smoothie Bowl Mangga Granola', category: 'Sarapan', time: 10, calories: 370,
    protein: 10, carbs: 64, fat: 8, rating: 4.7, color: Color(0xFFFFE082), vegetarian: true,
    description: 'Smoothie Bowl Mangga Granola berbahan mangga, yogurt dan granola; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Mangga', 1, 'buah', 'Buah'),
      Ingredient('Yogurt', 100, 'gr', 'Lainnya'),
      Ingredient('Granola', 30, 'gr', 'Karbohidrat'),
      Ingredient('Kiwi', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Siapkan mangga, yogurt, granola dan kiwi.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r118', name: 'Roti Gandum Telur Ceplok', category: 'Sarapan', time: 10, calories: 350,
    protein: 21, carbs: 30, fat: 16, rating: 4.9, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Roti Gandum Telur Ceplok berbahan roti gandum, telur dan tomat; renyah dengan minyak secukupnya.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Mentega', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Siapkan dan bumbui telur dengan mentega.',
      'Panaskan sedikit minyak di teflon anti lengket.',
      'Goreng hingga kecokelatan, lalu tiriskan.',
      'Sajikan dengan roti gandum dan tomat.',
    ],
  ),
  Recipe(
    id: 'r119', name: 'Roti Gandum Alpukat Tomat', category: 'Sarapan', time: 8, calories: 425,
    protein: 12, carbs: 43, fat: 23, rating: 4.2, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Roti Gandum Alpukat Tomat berbahan roti gandum, alpukat dan tomat; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Alpukat', 1, 'buah', 'Buah'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Jeruk Nipis', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Siapkan roti gandum, alpukat dan tomat.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r120', name: 'Roti Gandum Tuna Timun', category: 'Sarapan', time: 8, calories: 275,
    protein: 29, carbs: 29, fat: 5, rating: 4.7, color: Color(0xFFFFE0B2), vegetarian: false,
    description: 'Roti Gandum Tuna Timun berbahan roti gandum, tuna kaleng dan timun; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Tuna Kaleng', 80, 'gr', 'Protein'),
      Ingredient('Timun', 1, 'buah', 'Sayuran'),
      Ingredient('Selada', 30, 'gr', 'Sayuran'),
    ],
    steps: [
      'Siapkan roti gandum, tuna kaleng, timun dan selada.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r121', name: 'Roti Gandum Keju Cottage Stroberi', category: 'Sarapan', time: 5, calories: 255,
    protein: 18, carbs: 32, fat: 6, rating: 4.4, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Roti Gandum Keju Cottage Stroberi berbahan roti gandum, keju cottage dan stroberi; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Keju Cottage', 80, 'gr', 'Protein'),
      Ingredient('Stroberi', 4, 'buah', 'Buah'),
    ],
    steps: [
      'Siapkan roti gandum, keju cottage dan stroberi.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r122', name: 'Roti Gandum Pisang Madu', category: 'Sarapan', time: 5, calories: 425,
    protein: 13, carbs: 71, fat: 10, rating: 4.6, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Roti Gandum Pisang Madu berbahan roti gandum, pisang dan selai kacang; cepat disusun tanpa memasak.',
    ingredients: [
      Ingredient('Roti Gandum', 2, 'lembar', 'Karbohidrat'),
      Ingredient('Pisang', 1, 'buah', 'Buah'),
      Ingredient('Madu', 1, 'sdm', 'Lainnya'),
      Ingredient('Selai Kacang', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Siapkan roti gandum, pisang dan selai kacang.',
      'Susun bahan secara berlapis atau tata di atas piring.',
      'Sajikan segera.',
    ],
  ),
  Recipe(
    id: 'r123', name: 'Roti Pita Telur Sayur', category: 'Sarapan', time: 12, calories: 345,
    protein: 19, carbs: 40, fat: 12, rating: 4.3, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Roti Pita Telur Sayur berbahan roti pita, telur dan tomat; praktis dibawa ke mana saja.',
    ingredients: [
      Ingredient('Roti Pita', 1, 'lembar', 'Karbohidrat'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Selada', 30, 'gr', 'Sayuran'),
    ],
    steps: [
      'Siapkan dan potong telur, tomat dan selada.',
      'Letakkan isian di atas roti pita.',
      'Lipat atau gulung rapat, lalu potong dua.',
    ],
  ),
  Recipe(
    id: 'r124', name: 'Wrap Tuna Selada', category: 'Sarapan', time: 10, calories: 250,
    protein: 25, carbs: 24, fat: 6, rating: 4.7, color: Color(0xFFE1BEE7), vegetarian: false,
    description: 'Wrap Tuna Selada berbahan tortilla gandum, tuna kaleng dan selada; praktis dibawa ke mana saja.',
    ingredients: [
      Ingredient('Tortilla Gandum', 1, 'lembar', 'Karbohidrat'),
      Ingredient('Tuna Kaleng', 80, 'gr', 'Protein'),
      Ingredient('Selada', 50, 'gr', 'Sayuran'),
      Ingredient('Timun', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Siapkan dan potong tuna kaleng, selada dan timun.',
      'Letakkan isian di atas tortilla gandum.',
      'Lipat atau gulung rapat, lalu potong dua.',
    ],
  ),
  Recipe(
    id: 'r125', name: 'Wrap Ayam Alpukat', category: 'Sarapan', time: 15, calories: 405,
    protein: 36, carbs: 25, fat: 18, rating: 4.3, color: Color(0xFFFFE082), vegetarian: false,
    description: 'Wrap Ayam Alpukat berbahan tortilla gandum, dada ayam dan alpukat; praktis dibawa ke mana saja.',
    ingredients: [
      Ingredient('Tortilla Gandum', 1, 'lembar', 'Karbohidrat'),
      Ingredient('Dada Ayam', 100, 'gr', 'Protein'),
      Ingredient('Alpukat', 0.5, 'buah', 'Buah'),
      Ingredient('Selada', 30, 'gr', 'Sayuran'),
    ],
    steps: [
      'Siapkan dan potong dada ayam, alpukat dan selada.',
      'Letakkan isian di atas tortilla gandum.',
      'Lipat atau gulung rapat, lalu potong dua.',
    ],
  ),
  Recipe(
    id: 'r126', name: 'Wrap Tempe Sayur', category: 'Sarapan', time: 15, calories: 330,
    protein: 20, carbs: 35, fat: 12, rating: 4.6, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Wrap Tempe Sayur berbahan tortilla gandum, tempe dan kol; praktis dibawa ke mana saja.',
    ingredients: [
      Ingredient('Tortilla Gandum', 1, 'lembar', 'Karbohidrat'),
      Ingredient('Tempe', 80, 'gr', 'Protein'),
      Ingredient('Kol', 50, 'gr', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Siapkan dan potong tempe, kol dan wortel.',
      'Letakkan isian di atas tortilla gandum.',
      'Lipat atau gulung rapat, lalu potong dua.',
    ],
  ),
  Recipe(
    id: 'r127', name: 'Omelet Keju Cottage Tomat', category: 'Sarapan', time: 10, calories: 215,
    protein: 19, carbs: 8, fat: 12, rating: 4.8, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Omelet Keju Cottage Tomat berbahan telur, keju cottage dan tomat; tinggi protein dan cepat dibuat.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Keju Cottage', 50, 'gr', 'Protein'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
    ],
    steps: [
      'Kocok telur dengan garam dan lada.',
      'Iris halus keju cottage dan tomat, tumis sebentar.',
      'Tuang telur ke teflon, masak dengan api kecil hingga matang, lalu lipat.',
    ],
  ),
  Recipe(
    id: 'r128', name: 'Dadar Bayam Telur', category: 'Sarapan', time: 10, calories: 175,
    protein: 14, carbs: 7, fat: 10, rating: 4.8, color: Color(0xFFFFE0B2), vegetarian: true,
    description: 'Dadar Bayam Telur berbahan telur dan bayam; tinggi protein dan cepat dibuat.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Bayam', 0.5, 'ikat', 'Sayuran'),
      Ingredient('Bawang Merah', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Kocok telur dengan garam dan lada.',
      'Iris halus bayam, tumis sebentar.',
      'Tuang telur ke teflon, masak dengan api kecil hingga matang, lalu lipat.',
    ],
  ),
  Recipe(
    id: 'r129', name: 'Dadar Wortel Buncis', category: 'Sarapan', time: 12, calories: 195,
    protein: 14, carbs: 12, fat: 10, rating: 4.6, color: Color(0xFFFFF9C4), vegetarian: true,
    description: 'Dadar Wortel Buncis berbahan telur, wortel dan buncis; tinggi protein dan cepat dibuat.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Buncis', 50, 'gr', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
    ],
    steps: [
      'Kocok telur dengan garam dan lada.',
      'Iris halus wortel dan buncis, tumis sebentar.',
      'Tuang telur ke teflon, masak dengan api kecil hingga matang, lalu lipat.',
    ],
  ),
  Recipe(
    id: 'r130', name: 'Dadar Paprika Jamur', category: 'Sarapan', time: 12, calories: 215,
    protein: 14, carbs: 8, fat: 14, rating: 4.2, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Dadar Paprika Jamur berbahan telur, paprika dan jamur; tinggi protein dan cepat dibuat.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Paprika', 1, 'buah', 'Sayuran'),
      Ingredient('Jamur', 50, 'gr', 'Sayuran'),
      Ingredient('Mentega', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Kocok telur dengan garam dan lada.',
      'Iris halus paprika dan jamur, tumis sebentar.',
      'Tuang telur ke teflon, masak dengan api kecil hingga matang, lalu lipat.',
    ],
  ),
  Recipe(
    id: 'r131', name: 'Telur Rebus Sayur Kukus', category: 'Sarapan', time: 15, calories: 215,
    protein: 16, carbs: 15, fat: 10, rating: 4.6, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Telur Rebus Sayur Kukus berbahan telur, brokoli dan wortel; sederhana dan sehat.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Brokoli', 100, 'gr', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Cuci bersih telur, brokoli dan wortel.',
      'Rebus dalam air mendidih hingga matang.',
      'Tiriskan, lalu sajikan dengan sedikit garam dan lada.',
    ],
  ),
  Recipe(
    id: 'r134', name: 'Tumis Tahu Tauge Pagi', category: 'Sarapan', time: 12, calories: 135,
    protein: 12, carbs: 11, fat: 5, rating: 4.6, color: Color(0xFFFFF59D), vegetarian: true,
    description: 'Tumis Tahu Tauge Pagi berbahan tahu dan tauge; praktis dan cepat dimasak.',
    ingredients: [
      Ingredient('Tahu', 2, 'potong', 'Protein'),
      Ingredient('Tauge', 100, 'gr', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Cuci dan potong tahu dan tauge sesuai selera.',
      'Tumis daun bawang dan bawang putih hingga harum, lalu masukkan tahu.',
      'Tambahkan tauge dan bumbui secukupnya, masak hingga matang.',
      'Sajikan selagi hangat.',
    ],
  ),
  Recipe(
    id: 'r135', name: 'Nasi Goreng Merah Tempe', category: 'Sarapan', time: 18, calories: 395,
    protein: 21, carbs: 55, fat: 10, rating: 4.4, color: Color(0xFFF8BBD0), vegetarian: true,
    description: 'Nasi Goreng Merah Tempe berbahan nasi merah, tempe dan buncis; praktis dan cepat dimasak.',
    ingredients: [
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Tempe', 80, 'gr', 'Protein'),
      Ingredient('Buncis', 50, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Cuci nasi merah, potong tempe dan buncis sesuai selera.',
      'Tumis bawang putih dan kecap manis hingga harum, lalu masukkan tempe.',
      'Tambahkan buncis dan bumbui secukupnya, masak hingga matang.',
      'Sajikan hangat bersama nasi merah.',
    ],
  ),
  Recipe(
    id: 'r136', name: 'Nasi Goreng Ayam Sayur', category: 'Sarapan', time: 20, calories: 350,
    protein: 30, carbs: 46, fat: 5, rating: 4.7, color: Color(0xFFFFE0B2), vegetarian: false,
    description: 'Nasi Goreng Ayam Sayur berbahan nasi merah, dada ayam dan wortel; praktis dan cepat dimasak.',
    ingredients: [
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Dada Ayam', 80, 'gr', 'Protein'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Kol', 50, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Cuci dan potong nasi merah, dada ayam, wortel dan kol sesuai selera.',
      'Tumis bawang putih hingga harum, lalu masukkan dada ayam.',
      'Tambahkan wortel dan kol dan bumbui secukupnya, masak hingga matang.',
      'Sajikan hangat bersama nasi merah.',
    ],
  ),
  
  // ---------------- MAKAN SIANG ----------------
  Recipe(
    id: 'r5', name: 'Ayam Panggang', category: 'Makan Siang', time: 30, calories: 520,
    protein: 42, carbs: 55, fat: 14, rating: 4.9, color: Color(0xFFEF9A9A), vegetarian: false,
    description: 'Dada ayam panggang bumbu kecap dengan nasi merah dan brokoli.',
    ingredients: [
      Ingredient('Dada Ayam', 250, 'gr', 'Protein'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Brokoli', 200, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 3, 'siung', 'Lainnya'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Marinasi ayam dengan bawang putih dan kecap selama 15 menit.',
      'Panggang ayam di oven 200°C selama 20 menit hingga matang.',
      'Tumis atau kukus brokoli sebentar.',
      'Sajikan ayam dengan nasi merah dan brokoli.',
    ],
  ),
  Recipe(
    id: 'r6', name: 'Salad Sayur', category: 'Makan Siang', time: 15, calories: 200,
    protein: 6, carbs: 20, fat: 10, rating: 4.6, color: Color(0xFFC5E1A5), vegetarian: true,
    description: 'Salad segar dengan saus minyak zaitun dan jeruk nipis.',
    ingredients: [
      Ingredient('Selada', 100, 'gr', 'Sayuran'),
      Ingredient('Tomat', 2, 'buah', 'Sayuran'),
      Ingredient('Timun', 1, 'buah', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Minyak Zaitun', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Cuci dan potong semua sayuran.',
      'Campur dalam mangkuk besar.',
      'Siram dengan minyak zaitun, garam, dan lada, lalu aduk rata.',
    ],
  ),
  Recipe(
    id: 'r7', name: 'Pecel Tahu Tempe', category: 'Makan Siang', time: 25, calories: 430,
    protein: 22, carbs: 48, fat: 16, rating: 4.5, color: Color(0xFFD7CCC8), vegetarian: true,
    description: 'Sayuran rebus, tahu, dan tempe dengan bumbu kacang.',
    ingredients: [
      Ingredient('Tahu', 2, 'potong', 'Protein'),
      Ingredient('Tempe', 100, 'gr', 'Protein'),
      Ingredient('Bayam', 1, 'ikat', 'Sayuran'),
      Ingredient('Kacang Tanah', 50, 'gr', 'Lainnya'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
    ],
    steps: [
      'Rebus bayam sebentar, tiriskan.',
      'Goreng/panggang tahu dan tempe.',
      'Haluskan kacang tanah dengan bumbu menjadi sambal pecel.',
      'Sajikan semua dengan nasi merah dan siram sambal.',
    ],
  ),
  Recipe(
    id: 'r8', name: 'Ikan Bakar & Tumis Kangkung', category: 'Makan Siang', time: 35, calories: 480,
    protein: 40, carbs: 40, fat: 15, rating: 4.7, color: Color(0xFFB3E5FC), vegetarian: false,
    description: 'Ikan nila bakar dengan tumis kangkung dan nasi merah.',
    ingredients: [
      Ingredient('Ikan Nila', 300, 'gr', 'Protein'),
      Ingredient('Kangkung', 1, 'ikat', 'Sayuran'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Jeruk Nipis', 1, 'buah', 'Buah'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Lumuri ikan dengan jeruk nipis dan garam, diamkan 10 menit.',
      'Bakar ikan hingga matang kecokelatan.',
      'Tumis kangkung dengan bawang putih.',
      'Sajikan bersama nasi merah.',
    ],
  ),
  Recipe(
    id: 'r39', name: 'Ayam Teriyaki', category: 'Makan Siang', time: 30, calories: 475,
    protein: 38, carbs: 58, fat: 10, rating: 4.8, color: Color(0xFFEF9A9A), vegetarian: false,
    description: 'Dada ayam saus teriyaki dengan nasi merah dan brokoli.',
    ingredients: [
      Ingredient('Dada Ayam', 200, 'gr', 'Protein'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Kecap Manis', 2, 'sdm', 'Lainnya'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Brokoli', 100, 'gr', 'Sayuran'),
    ],
    steps: [
      'Marinasi ayam dengan kecap manis.',
      'Panggang atau tumis hingga matang.',
      'Sajikan dengan nasi merah, wortel, dan brokoli kukus.',
    ],
  ),
  Recipe(
    id: 'r40', name: 'Gado-gado', category: 'Makan Siang', time: 25, calories: 400,
    protein: 20, carbs: 40, fat: 18, rating: 4.9, color: Color(0xFFC5E1A5), vegetarian: true,
    description: 'Sayuran rebus, tahu, tempe, dan telur dengan bumbu kacang.',
    ingredients: [
      Ingredient('Tahu', 2, 'potong', 'Protein'),
      Ingredient('Tempe', 50, 'gr', 'Protein'),
      Ingredient('Kentang', 1, 'buah', 'Karbohidrat'),
      Ingredient('Kol', 100, 'gr', 'Sayuran'),
      Ingredient('Kacang Tanah', 50, 'gr', 'Lainnya'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
    ],
    steps: [
      'Rebus kentang, kol, dan telur.',
      'Goreng tahu dan tempe.',
      'Siram bumbu kacang halus di atas semua bahan.',
    ],
  ),
  Recipe(
    id: 'r41', name: 'Pepes Ikan Kembung', category: 'Makan Siang', time: 40, calories: 420,
    protein: 36, carbs: 42, fat: 12, rating: 4.6, color: Color(0xFFD7CCC8), vegetarian: false,
    description: 'Ikan kembung kukus bumbu kemangi dalam daun pisang.',
    ingredients: [
      Ingredient('Ikan Kembung', 250, 'gr', 'Protein'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Kemangi', 1, 'ikat', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Lumuri ikan dengan bumbu halus, tambah tomat dan kemangi.',
      'Bungkus dengan daun pisang.',
      'Kukus 30 menit, sajikan dengan nasi merah.',
    ],
  ),
  Recipe(
    id: 'r42', name: 'Capcay Kuah Ayam', category: 'Makan Siang', time: 25, calories: 350,
    protein: 30, carbs: 35, fat: 10, rating: 4.3, color: Color(0xFFB3E5FC), vegetarian: false,
    description: 'Capcay kuah dengan ayam dan aneka sayuran.',
    ingredients: [
      Ingredient('Dada Ayam', 150, 'gr', 'Protein'),
      Ingredient('Kembang Kol', 100, 'gr', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Sawi Putih', 100, 'gr', 'Sayuran'),
      Ingredient('Nasi Merah', 100, 'gr', 'Karbohidrat'),
    ],
    steps: [
      'Tumis ayam hingga berubah warna.',
      'Masukkan wortel, kembang kol, dan sawi putih.',
      'Tambahkan air, masak hingga sayur matang.',
    ],
  ),
  Recipe(
    id: 'r43', name: 'Tumis Tempe Kacang Panjang', category: 'Makan Siang', time: 20, calories: 405,
    protein: 20, carbs: 50, fat: 14, rating: 4.4, color: Color(0xFFFFCC80), vegetarian: true,
    description: 'Tempe tumis dengan kacang panjang dan nasi merah.',
    ingredients: [
      Ingredient('Tempe', 150, 'gr', 'Protein'),
      Ingredient('Kacang Panjang', 100, 'gr', 'Sayuran'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Goreng tempe hingga kekuningan.',
      'Tumis bawang putih dan kacang panjang.',
      'Campur tempe, bumbui, sajikan dengan nasi.',
    ],
  ),
  Recipe(
    id: 'r44', name: 'Pasta Gandum Tuna', category: 'Makan Siang', time: 25, calories: 450,
    protein: 28, carbs: 62, fat: 10, rating: 4.6, color: Color(0xFFDCEDC8), vegetarian: false,
    description: 'Pasta gandum saus tomat dan tuna.',
    ingredients: [
      Ingredient('Pasta Gandum', 80, 'gr', 'Karbohidrat'),
      Ingredient('Tuna Kaleng', 100, 'gr', 'Protein'),
      Ingredient('Tomat', 2, 'buah', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
      Ingredient('Minyak Zaitun', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Rebus pasta hingga al dente.',
      'Tumis bawang putih dan tomat, tambahkan tuna.',
      'Campur pasta dengan saus.',
    ],
  ),
  Recipe(
    id: 'r45', name: 'Ayam Rica-Rica Light', category: 'Makan Siang', time: 30, calories: 460,
    protein: 38, carbs: 50, fat: 12, rating: 4.4, color: Color(0xFFFFAB91), vegetarian: false,
    description: 'Ayam rica-rica pedas segar dengan sedikit minyak.',
    ingredients: [
      Ingredient('Dada Ayam', 200, 'gr', 'Protein'),
      Ingredient('Cabai Merah', 3, 'buah', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Jeruk Nipis', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Haluskan cabai dan tomat, tumis hingga harum.',
      'Masukkan ayam, masak hingga matang.',
      'Peras jeruk nipis, sajikan dengan nasi merah.',
    ],
  ),
  Recipe(
    id: 'r46', name: 'Semur Tahu Telur', category: 'Makan Siang', time: 25, calories: 415,
    protein: 24, carbs: 48, fat: 14, rating: 4.5, color: Color(0xFFB2DFDB), vegetarian: true,
    description: 'Semur tahu dan telur dengan kecap manis.',
    ingredients: [
      Ingredient('Tahu', 3, 'potong', 'Protein'),
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Kecap Manis', 2, 'sdm', 'Lainnya'),
      Ingredient('Bawang Merah', 3, 'siung', 'Lainnya'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
    ],
    steps: [
      'Tumis bawang merah, tambahkan air dan kecap.',
      'Masukkan telur rebus dan tahu.',
      'Masak hingga bumbu meresap, sajikan dengan nasi.',
    ],
  ),
  Recipe(
    id: 'r47', name: 'Salad Tuna Alpukat', category: 'Makan Siang', time: 15, calories: 355,
    protein: 26, carbs: 18, fat: 20, rating: 4.8, color: Color(0xFFEF9A9A), vegetarian: false,
    description: 'Salad tuna dan alpukat dengan minyak zaitun.',
    ingredients: [
      Ingredient('Tuna Kaleng', 100, 'gr', 'Protein'),
      Ingredient('Alpukat', 1, 'buah', 'Buah'),
      Ingredient('Selada', 100, 'gr', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Minyak Zaitun', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Sobek selada dan potong tomat.',
      'Tambahkan tuna dan irisan alpukat.',
      'Siram minyak zaitun, garam, dan lada.',
    ],
  ),
  Recipe(
    id: 'r48', name: 'Sup Ikan Tomat', category: 'Makan Siang', time: 25, calories: 310,
    protein: 34, carbs: 26, fat: 8, rating: 4.7, color: Color(0xFFC5E1A5), vegetarian: false,
    description: 'Sup ikan nila segar dengan tomat dan kentang.',
    ingredients: [
      Ingredient('Ikan Nila', 200, 'gr', 'Protein'),
      Ingredient('Tomat', 2, 'buah', 'Sayuran'),
      Ingredient('Kentang', 1, 'buah', 'Karbohidrat'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Jahe', 1, 'ruas', 'Lainnya'),
    ],
    steps: [
      'Rebus air dengan jahe, masukkan kentang dan tomat.',
      'Tambahkan potongan ikan.',
      'Masak hingga matang, taburi daun bawang.',
    ],
  ),
  Recipe(
    id: 'r49', name: 'Rice Bowl Ayam Jagung', category: 'Makan Siang', time: 25, calories: 480,
    protein: 36, carbs: 62, fat: 10, rating: 4.6, color: Color(0xFFD7CCC8), vegetarian: false,
    description: 'Nasi merah dengan ayam kecap, jagung, dan brokoli.',
    ingredients: [
      Ingredient('Dada Ayam', 150, 'gr', 'Protein'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Jagung', 1, 'buah', 'Sayuran'),
      Ingredient('Brokoli', 100, 'gr', 'Sayuran'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Tumis ayam potong dadu dengan kecap.',
      'Kukus brokoli dan jagung.',
      'Tata semua di atas nasi merah dalam mangkuk.',
    ],
  ),
  Recipe(
    id: 'r50', name: 'Mie Goreng Sayur Telur', category: 'Makan Siang', time: 20, calories: 460,
    protein: 20, carbs: 64, fat: 14, rating: 4.2, color: Color(0xFFB3E5FC), vegetarian: true,
    description: 'Mie goreng dengan sawi, wortel, dan telur.',
    ingredients: [
      Ingredient('Mie Telur', 100, 'gr', 'Karbohidrat'),
      Ingredient('Telur', 1, 'butir', 'Protein'),
      Ingredient('Sawi Hijau', 100, 'gr', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Rebus mie hingga matang, tiriskan.',
      'Tumis wortel dan sawi, tambahkan telur.',
      'Masukkan mie dan kecap, aduk rata.',
    ],
  ),
  Recipe(
    id: 'r51', name: 'Nasi Teri Kacang', category: 'Makan Siang', time: 25, calories: 430,
    protein: 22, carbs: 58, fat: 12, rating: 4.7, color: Color(0xFFFFCC80), vegetarian: false,
    description: 'Nasi merah dengan ikan teri, kacang, dan lalapan timun.',
    ingredients: [
      Ingredient('Ikan Teri', 30, 'gr', 'Protein'),
      Ingredient('Kacang Tanah', 20, 'gr', 'Lainnya'),
      Ingredient('Nasi Merah', 150, 'gr', 'Karbohidrat'),
      Ingredient('Timun', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Goreng teri dan kacang tanah hingga renyah.',
      'Tata di atas nasi merah.',
      'Sajikan dengan irisan timun.',
    ],
  ),
  Recipe(
    id: 'r52', name: 'Sayur Lodeh Tempe', category: 'Makan Siang', time: 30, calories: 390,
    protein: 18, carbs: 48, fat: 14, rating: 4.5, color: Color(0xFFDCEDC8), vegetarian: true,
    description: 'Lodeh labu siam dan kacang panjang berkuah santan ringan.',
    ingredients: [
      Ingredient('Tempe', 100, 'gr', 'Protein'),
      Ingredient('Labu Siam', 100, 'gr', 'Sayuran'),
      Ingredient('Kacang Panjang', 50, 'gr', 'Sayuran'),
      Ingredient('Santan', 60, 'ml', 'Lainnya'),
      Ingredient('Nasi Merah', 120, 'gr', 'Karbohidrat'),
    ],
    steps: [
      'Rebus labu siam dan kacang panjang dengan bumbu.',
      'Tambahkan tempe dan santan.',
      'Masak hingga matang, sajikan dengan nasi.',
    ],
  ),
  // ---------------- MAKAN MALAM ----------------
  Recipe(
    id: 'r9', name: 'Sup Sayur', category: 'Makan Malam', time: 20, calories: 260,
    protein: 12, carbs: 30, fat: 8, rating: 4.7, color: Color(0xFFA5D6A7), vegetarian: true,
    description: 'Sup hangat berisi tahu, wortel, dan bayam.',
    ingredients: [
      Ingredient('Tahu', 2, 'potong', 'Protein'),
      Ingredient('Wortel', 2, 'buah', 'Sayuran'),
      Ingredient('Bayam', 1, 'ikat', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang putih hingga harum, tambahkan air.',
      'Masukkan wortel dan didihkan hingga empuk.',
      'Tambahkan tahu dan bayam, masak 3 menit. Bumbui secukupnya.',
    ],
  ),
  Recipe(
    id: 'r10', name: 'Tumis Tahu Brokoli', category: 'Makan Malam', time: 20, calories: 300,
    protein: 18, carbs: 20, fat: 14, rating: 4.4, color: Color(0xFFDCEDC8), vegetarian: true,
    description: 'Tumisan ringan tahu dan brokoli yang mengenyangkan.',
    ingredients: [
      Ingredient('Tahu', 3, 'potong', 'Protein'),
      Ingredient('Brokoli', 200, 'gr', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Goreng sebentar potongan tahu hingga kuning.',
      'Tumis bawang putih, masukkan wortel dan brokoli.',
      'Tambahkan tahu, bumbui, aduk hingga matang.',
    ],
  ),
  Recipe(
    id: 'r11', name: 'Sup Ayam Jagung', category: 'Makan Malam', time: 30, calories: 340,
    protein: 30, carbs: 28, fat: 9, rating: 4.6, color: Color(0xFFFFF176), vegetarian: false,
    description: 'Sup ayam dengan jagung manis, wortel, dan kentang.',
    ingredients: [
      Ingredient('Dada Ayam', 150, 'gr', 'Protein'),
      Ingredient('Jagung', 1, 'buah', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Kentang', 1, 'buah', 'Karbohidrat'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
    ],
    steps: [
      'Rebus ayam hingga matang, ambil kaldunya.',
      'Masukkan jagung, wortel, dan kentang ke dalam kaldu.',
      'Masak hingga empuk, tambahkan ayam suwir dan daun bawang.',
    ],
  ),
  Recipe(
    id: 'r12', name: 'Capcay Udang', category: 'Makan Malam', time: 20, calories: 310,
    protein: 24, carbs: 22, fat: 12, rating: 4.5, color: Color(0xFFFFCCBC), vegetarian: false,
    description: 'Tumis aneka sayuran dengan udang, rendah kalori dan kaya protein.',
    ingredients: [
      Ingredient('Udang', 150, 'gr', 'Protein'),
      Ingredient('Brokoli', 100, 'gr', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Kembang Kol', 100, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang putih hingga harum, masukkan udang.',
      'Tambahkan wortel, kembang kol, dan brokoli.',
      'Tuang sedikit air, masak hingga sayur matang namun tetap renyah.',
    ],
  ),
  Recipe(
    id: 'r71', name: 'Ikan Kukus Jahe', category: 'Makan Malam', time: 25, calories: 250,
    protein: 34, carbs: 10, fat: 8, rating: 4.2, color: Color(0xFFA5D6A7), vegetarian: false,
    description: 'Ikan nila kukus dengan jahe dan daun bawang.',
    ingredients: [
      Ingredient('Ikan Nila', 250, 'gr', 'Protein'),
      Ingredient('Jahe', 1, 'ruas', 'Lainnya'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Jeruk Nipis', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Lumuri ikan dengan garam dan jeruk nipis.',
      'Taburi irisan jahe.',
      'Kukus 15 menit, tabur daun bawang.',
    ],
  ),
  Recipe(
    id: 'r72', name: 'Sup Brokoli Kentang', category: 'Makan Malam', time: 25, calories: 230,
    protein: 10, carbs: 32, fat: 7, rating: 4.7, color: Color(0xFFDCEDC8), vegetarian: true,
    description: 'Sup kental brokoli dan kentang dengan susu.',
    ingredients: [
      Ingredient('Brokoli', 150, 'gr', 'Sayuran'),
      Ingredient('Kentang', 1, 'buah', 'Karbohidrat'),
      Ingredient('Susu', 100, 'ml', 'Lainnya'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Rebus brokoli dan kentang hingga empuk.',
      'Haluskan dengan sedikit kuahnya.',
      'Tambahkan susu dan bumbu, panaskan.',
    ],
  ),
  Recipe(
    id: 'r73', name: 'Tumis Kangkung Tahu', category: 'Makan Malam', time: 15, calories: 210,
    protein: 15, carbs: 15, fat: 10, rating: 4.8, color: Color(0xFFFFF176), vegetarian: true,
    description: 'Kangkung tumis cabai dengan tahu goreng.',
    ingredients: [
      Ingredient('Kangkung', 1, 'ikat', 'Sayuran'),
      Ingredient('Tahu', 3, 'potong', 'Protein'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
      Ingredient('Cabai Merah', 2, 'buah', 'Sayuran'),
    ],
    steps: [
      'Goreng tahu hingga kuning.',
      'Tumis bawang putih dan cabai.',
      'Masukkan kangkung dan tahu, aduk sebentar.',
    ],
  ),
  Recipe(
    id: 'r74', name: 'Ayam Kukus Sayur', category: 'Makan Malam', time: 30, calories: 290,
    protein: 34, carbs: 20, fat: 8, rating: 4.3, color: Color(0xFFFFCCBC), vegetarian: false,
    description: 'Ayam dan sayuran kukus bumbu jahe.',
    ingredients: [
      Ingredient('Dada Ayam', 150, 'gr', 'Protein'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Brokoli', 100, 'gr', 'Sayuran'),
      Ingredient('Jahe', 1, 'ruas', 'Lainnya'),
    ],
    steps: [
      'Lumuri ayam dengan jahe dan garam.',
      'Susun bersama sayuran dalam kukusan.',
      'Kukus 25 menit hingga matang.',
    ],
  ),
  Recipe(
    id: 'r75', name: 'Sup Jamur Tahu', category: 'Makan Malam', time: 20, calories: 190,
    protein: 14, carbs: 18, fat: 7, rating: 4.6, color: Color(0xFFB2EBF2), vegetarian: true,
    description: 'Sup jamur bening dengan tahu dan wortel.',
    ingredients: [
      Ingredient('Jamur', 150, 'gr', 'Sayuran'),
      Ingredient('Tahu', 2, 'potong', 'Protein'),
      Ingredient('Seledri', 1, 'batang', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Tumis bawang putih, tambahkan air.',
      'Masukkan wortel dan jamur hingga empuk.',
      'Tambahkan tahu dan seledri.',
    ],
  ),
  Recipe(
    id: 'r76', name: 'Salad Telur Alpukat', category: 'Makan Malam', time: 15, calories: 320,
    protein: 16, carbs: 14, fat: 22, rating: 4.5, color: Color(0xFFC8E6C9), vegetarian: true,
    description: 'Salad telur rebus dengan alpukat dan selada.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Alpukat', 1, 'buah', 'Buah'),
      Ingredient('Selada', 80, 'gr', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
    ],
    steps: [
      'Rebus telur, belah dua.',
      'Susun selada, tomat, dan alpukat.',
      'Tata telur di atasnya, beri garam dan lada.',
    ],
  ),
  Recipe(
    id: 'r77', name: 'Tumis Tempe Buncis', category: 'Makan Malam', time: 20, calories: 260,
    protein: 18, carbs: 20, fat: 12, rating: 4.5, color: Color(0xFFF0F4C3), vegetarian: true,
    description: 'Tempe dan buncis tumis pedas ringan.',
    ingredients: [
      Ingredient('Tempe', 100, 'gr', 'Protein'),
      Ingredient('Buncis', 150, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
      Ingredient('Cabai Merah', 2, 'buah', 'Sayuran'),
    ],
    steps: [
      'Potong tempe, goreng sebentar.',
      'Tumis bawang putih dan cabai.',
      'Masukkan buncis dan tempe, masak hingga matang.',
    ],
  ),
  Recipe(
    id: 'r78', name: 'Udang Tumis Brokoli', category: 'Makan Malam', time: 15, calories: 225,
    protein: 26, carbs: 12, fat: 8, rating: 4.4, color: Color(0xFFCFD8DC), vegetarian: false,
    description: 'Udang tumis bawang putih dan jahe dengan brokoli.',
    ingredients: [
      Ingredient('Udang', 200, 'gr', 'Protein'),
      Ingredient('Brokoli', 150, 'gr', 'Sayuran'),
      Ingredient('Bawang Putih', 3, 'siung', 'Lainnya'),
      Ingredient('Jahe', 1, 'ruas', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang putih dan jahe.',
      'Masukkan udang hingga berubah warna.',
      'Tambahkan brokoli, masak sebentar.',
    ],
  ),
  Recipe(
    id: 'r79', name: 'Sup Ikan Bening', category: 'Makan Malam', time: 25, calories: 230,
    protein: 30, carbs: 14, fat: 6, rating: 4.8, color: Color(0xFFA5D6A7), vegetarian: false,
    description: 'Sup ikan kuah bening segar dengan tomat dan wortel.',
    ingredients: [
      Ingredient('Ikan Nila', 200, 'gr', 'Protein'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Wortel', 1, 'buah', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Jeruk Nipis', 1, 'buah', 'Buah'),
    ],
    steps: [
      'Didihkan air dengan bumbu dasar.',
      'Masukkan wortel dan tomat.',
      'Tambahkan ikan, masak 10 menit, peras jeruk nipis.',
    ],
  ),
  Recipe(
    id: 'r80', name: 'Omelet Jamur Bayam', category: 'Makan Malam', time: 15, calories: 255,
    protein: 20, carbs: 8, fat: 16, rating: 4.6, color: Color(0xFFDCEDC8), vegetarian: true,
    description: 'Omelet tebal dengan jamur dan bayam.',
    ingredients: [
      Ingredient('Telur', 3, 'butir', 'Protein'),
      Ingredient('Jamur', 100, 'gr', 'Sayuran'),
      Ingredient('Bayam', 1, 'ikat', 'Sayuran'),
      Ingredient('Mentega', 1, 'sdt', 'Lainnya'),
    ],
    steps: [
      'Tumis jamur dan bayam dengan mentega.',
      'Tuang kocokan telur.',
      'Masak hingga matang, lipat.',
    ],
  ),
  Recipe(
    id: 'r81', name: 'Ayam Tumis Jamur', category: 'Makan Malam', time: 20, calories: 275,
    protein: 32, carbs: 14, fat: 10, rating: 4.5, color: Color(0xFFFFF176), vegetarian: false,
    description: 'Ayam tumis jamur dan bawang bombay dengan kecap.',
    ingredients: [
      Ingredient('Dada Ayam', 150, 'gr', 'Protein'),
      Ingredient('Jamur', 150, 'gr', 'Sayuran'),
      Ingredient('Bawang Bombay', 1, 'buah', 'Sayuran'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang bombay hingga harum.',
      'Masukkan ayam hingga matang.',
      'Tambahkan jamur dan kecap.',
    ],
  ),
  Recipe(
    id: 'r82', name: 'Sup Telur Tomat', category: 'Makan Malam', time: 15, calories: 185,
    protein: 14, carbs: 14, fat: 8, rating: 4.5, color: Color(0xFFFFCCBC), vegetarian: true,
    description: 'Sup telur tomat hangat ala rumahan.',
    ingredients: [
      Ingredient('Telur', 2, 'butir', 'Protein'),
      Ingredient('Tomat', 2, 'buah', 'Sayuran'),
      Ingredient('Daun Bawang', 1, 'batang', 'Sayuran'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Tumis bawang putih dan tomat, tambahkan air.',
      'Didihkan, tuang telur kocok perlahan.',
      'Taburi daun bawang.',
    ],
  ),
  Recipe(
    id: 'r83', name: 'Pepes Ayam Kemangi', category: 'Makan Malam', time: 35, calories: 250,
    protein: 34, carbs: 8, fat: 9, rating: 4.9, color: Color(0xFFB2EBF2), vegetarian: false,
    description: 'Ayam kukus bumbu kemangi dalam daun pisang.',
    ingredients: [
      Ingredient('Dada Ayam', 150, 'gr', 'Protein'),
      Ingredient('Kemangi', 1, 'ikat', 'Sayuran'),
      Ingredient('Tomat', 1, 'buah', 'Sayuran'),
      Ingredient('Bawang Merah', 3, 'siung', 'Lainnya'),
      Ingredient('Cabai Merah', 2, 'buah', 'Sayuran'),
    ],
    steps: [
      'Campur ayam dengan bumbu halus, tomat, dan kemangi.',
      'Bungkus dengan daun pisang.',
      'Kukus 30 menit.',
    ],
  ),
  Recipe(
    id: 'r84', name: 'Tahu Saus Jamur', category: 'Makan Malam', time: 20, calories: 225,
    protein: 18, carbs: 16, fat: 10, rating: 4.9, color: Color(0xFFC8E6C9), vegetarian: true,
    description: 'Tahu goreng dengan saus jamur kecap.',
    ingredients: [
      Ingredient('Tahu', 3, 'potong', 'Protein'),
      Ingredient('Jamur', 100, 'gr', 'Sayuran'),
      Ingredient('Kecap Manis', 1, 'sdm', 'Lainnya'),
      Ingredient('Bawang Putih', 2, 'siung', 'Lainnya'),
    ],
    steps: [
      'Goreng tahu hingga kuning.',
      'Tumis bawang putih dan jamur, beri kecap.',
      'Siram saus di atas tahu.',
    ],
  ),
];