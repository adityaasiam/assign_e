// lib/data/models/cart_model.dart
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/cart.dart';
import '../../domain/entities/cart_item.dart';
import 'product_model.dart';

part 'cart_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CartItemModel {
  final ProductModel product;
  final int quantity;

  CartItemModel({
    required this.product,
    required this.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) => _$CartItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$CartItemModelToJson(this);

  factory CartItemModel.fromEntity(CartItem item) => CartItemModel(
    product: ProductModel.fromEntity(item.product),
    quantity: item.quantity,
  );

  CartItem toEntity() => CartItem(
    product: product.toEntity(),
    quantity: quantity,
  );
}

@JsonSerializable(explicitToJson: true)
class CartModel {
  final List<CartItemModel> items;
  final DateTime lastUpdated;

  CartModel({required this.items, required this.lastUpdated});

  factory CartModel.fromJson(Map<String, dynamic> json) => _$CartModelFromJson(json);
  Map<String, dynamic> toJson() => _$CartModelToJson(this);

  factory CartModel.fromEntity(Cart cart) => CartModel(
    items: cart.items.map(CartItemModel.fromEntity).toList(),
    lastUpdated: cart.lastUpdated,
  );

  Cart toEntity() => Cart(
    items: items.map((e) => e.toEntity()).toList(),
    lastUpdated: lastUpdated,
  );
}
