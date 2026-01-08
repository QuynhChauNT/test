import '../../domain/entities/product.dart';

/// Product Model - Data layer
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.image,
    required super.price,
    required super.stock,
    required super.categoryId,
    super.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int,
      categoryId: json['categoryId'] as String,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
      'stock': stock,
      'categoryId': categoryId,
      'description': description,
    };
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      name: product.name,
      image: product.image,
      price: product.price,
      stock: product.stock,
      categoryId: product.categoryId,
      description: product.description,
    );
  }
}
