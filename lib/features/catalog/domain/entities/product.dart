import 'package:equatable/equatable.dart';

/// Product Entity - Domain layer
class Product extends Equatable {
  final String id;
  final String name;
  final String image;
  final double price;
  final int stock;
  final String categoryId;
  final String? description;

  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.stock,
    required this.categoryId,
    this.description,
  });

  @override
  List<Object?> get props =>
      [id, name, image, price, stock, categoryId, description];
}
