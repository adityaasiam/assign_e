// lib/data/models/wishlist_model.dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/wishlist.dart';
import 'wishlist_item_model.dart';

part 'wishlist_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WishlistModel {
  final List<WishlistItemModel> items;
  final DateTime lastUpdated;

  WishlistModel({required this.items, required this.lastUpdated});

  factory WishlistModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistModelToJson(this);

  factory WishlistModel.fromEntity(Wishlist wishlist) => WishlistModel(
        items: wishlist.items.map(WishlistItemModel.fromEntity).toList(),
        lastUpdated: DateTime.now(),
      );

  Wishlist toEntity() => Wishlist(
        items: items.map((e) => e.toEntity()).toList(),
      );
}
