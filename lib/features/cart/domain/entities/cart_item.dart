import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final String id;
  final String name;
  final String category;
  final int price;
  final int quantity;
  final bool isSelected;
  final String imageUrl;

  const CartItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.quantity,
    this.isSelected = true,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, category, price, quantity, isSelected, imageUrl];
}
