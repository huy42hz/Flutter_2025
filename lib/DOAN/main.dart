import 'package:flutter/material.dart';
import 'package:flutter_application_1/DOAN/home_page.dart';

class Flashcard {
  final String word;
  final String definition;
  final String example;

  Flashcard({
    required this.word,
    required this.definition,
    required this.example,
  });

  // Thêm phương thức toJson
  Map<String, dynamic> toJson() {
    return {'word': word, 'definition': definition, 'example': example};
  }

  // Thêm factory fromJson
  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      word: json['word'] ?? '',
      definition: json['definition'] ?? '',
      example: json['example'] ?? '',
    );
  }
}

// Dữ liệu mẫu ban đầu
final List<Flashcard> initialFlashcards = [
  Flashcard(
    word: "Ephemeral",
    definition: "Tồn tại trong thời gian rất ngắn; phù du.",
    example: "The beauty of the cherry blossoms is ephemeral.",
  ),
  Flashcard(
    word: "Ubiquitous",
    definition: "Có mặt ở khắp mọi nơi; phổ biến.",
    example: "Mobile phones are now ubiquitous across the globe.",
  ),
  Flashcard(
    word: "Nefarious",
    definition:
        "Độc ác, vô đạo đức (thường dùng để mô tả hành động hoặc kế hoạch).",
    example: "The villain's nefarious plot was eventually foiled.",
  ),
  Flashcard(
    word: "Resilience",
    definition: "Khả năng hồi phục nhanh chóng sau khó khăn.",
    example: "The team showed great resilience after losing the first game.",
  ),
  Flashcard(
    word: "Serendipity",
    definition:
        "Khả năng hoặc hành động tìm thấy những thứ quý giá hoặc thú vị một cách tình cờ.",
    example: "Finding the perfect job was a moment of pure serendipity.",
  ),
];

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng Light Theme với màu Pastel (Soft Theme)
    return MaterialApp(
      title: 'English Flashcard App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF90CAF9), // Light Blue
        scaffoldBackgroundColor: const Color(
          0xFFF0F4F8,
        ), // Nền Off-white/Xám nhạt
        useMaterial3: true,
        fontFamily: 'Inter',
        colorScheme:
            ColorScheme.fromSwatch(
              primarySwatch: Colors.blue,
              brightness: Brightness.light,
            ).copyWith(
              secondary: const Color(0xFF81C784), // Soft Green
              primary: const Color(0xFF90CAF9),
            ),
      ),
      // Truyền dữ liệu mẫu ban đầu vào HomePage
      home: FlashcardHomePage(initialFlashcards: initialFlashcards),
    );
  }
}
