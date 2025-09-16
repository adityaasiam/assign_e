// lib/domain/repositories/wishlist_repository.dart
import 'package:dartz/dartz.dart';
import '../entities/wishlist.dart';
import '../../core/errors/failures.dart';


abstract class WishlistRepository {
  Future<Either<Failure, Wishlist>> getWishlist();
  Future<Either<Failure, Wishlist>> addToWishlist(String productId);
  Future<Either<Failure, Wishlist>> removeFromWishlist(String productId);
  Future<Either<Failure, Wishlist>> clearWishlist();
}
