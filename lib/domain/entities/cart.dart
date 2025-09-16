import 'package:equatable/equatable.dart';
import 'cart_item.dart';

class Cart extends Equatable {
  final List<CartItem> items;
  final DateTime lastUpdated;

  const Cart({
    required this.items,
    required this.lastUpdated,
  });

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => items.isEmpty;

  Cart copyWith({
    List<CartItem>? items,
    DateTime? lastUpdated,
  }) {
    return Cart(
      items: items ?? this.items,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  CartItem? getCartItem(String productId) {
    final found = items.where((item) => item.product.id == productId);
    return found.isNotEmpty ? found.first : null;
  }

  @override
  List<Object?> get props => [items, lastUpdated];
}