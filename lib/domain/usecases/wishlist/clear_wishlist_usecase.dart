import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/no_params.dart';
import '../../repositories/wishlist_repository.dart';
import '../../entities/wishlist.dart';

class ClearWishlistUseCase {
  final WishlistRepository repository;

  ClearWishlistUseCase(this.repository);

  Future<Either<Failure, Wishlist>> call(NoParams params) async {
    return await repository.clearWishlist();
  }
}
