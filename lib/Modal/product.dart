import 'package:flutter_application_1/Modal/Rating.dart';

class Product {
  int id;
  String title;
  dynamic price;
  String description;
  String image;
  String category;
  Rating rating; // <-- thêm vào

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: json['price'] ?? 0,
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      rating: Rating.fromJson(json['rating'] ?? {}),  // <-- map rating
    );
  }
}
