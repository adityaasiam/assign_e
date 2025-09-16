import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../repositories/wishlist_repository.dart';
import '../../entities/wishlist.dart';

class RemoveFromWishlistUseCase {
  final WishlistRepository repository;

  RemoveFromWishlistUseCase(this.repository);

  Future<Either<Failure, Wishlist>> call(String productId) async {
    return await repository.removeFromWishlist(productId);
  }
}
