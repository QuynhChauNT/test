import 'package:equatable/equatable.dart';

/// Category Entity - Domain layer
class Category extends Equatable {
  final String id;
  final String name;
  final String icon;
  final int displayOrder;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.displayOrder,
  });

  @override
  List<Object> get props => [id, name, icon, displayOrder];
}
