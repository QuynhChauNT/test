import 'package:equatable/equatable.dart';
import 'order_item.dart';

/// Order Entity - Domain layer
class Order extends Equatable {
  final String id;
  final String orderNumber;
  final List<OrderItem> items;
  final double subtotal;
  final double tax;
  final double total;
  final DateTime createdAt;
  final String status;

  const Order({
    required this.id,
    required this.orderNumber,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.createdAt,
    required this.status,
  });

  @override
  List<Object> get props => [
        id,
        orderNumber,
        items,
        subtotal,
        tax,
        total,
        createdAt,
        status,
      ];
}
