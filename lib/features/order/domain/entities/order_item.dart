import 'package:equatable/equatable.dart';

/// Order Item Entity - Domain layer
class OrderItem extends Equatable {
  final String id;
  final String productId;
  final String productName;
  final String productImage;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  const OrderItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  @override
  List<Object> get props => [
        id,
        productId,
        productName,
        productImage,
        quantity,
        unitPrice,
        totalPrice,
      ];
}
