// lib/data/models/wishlist_item_model.dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/wishlist_item.dart';
import 'product_model.dart';

part 'wishlist_item_model.g.dart';

@JsonSerializable()
class WishlistItemModel {
  final ProductModel product;
  final DateTime addedAt;

  WishlistItemModel({
    required this.product,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  factory WishlistItemModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$WishlistItemModelToJson(this);

  factory WishlistItemModel.fromEntity(WishlistItem item) => WishlistItemModel(
        product: ProductModel.fromEntity(item.product),
        addedAt: item.addedAt,
      );

  WishlistItem toEntity() => WishlistItem(
        product: product.toEntity(),
        addedAt: addedAt,
      );
}






