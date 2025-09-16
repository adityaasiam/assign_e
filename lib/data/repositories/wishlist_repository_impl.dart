import 'package:dartz/dartz.dart';
import '../../domain/entities/wishlist.dart';
import '../../domain/entities/wishlist_item.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/wishlist_model.dart';
import '../models/product_model.dart';

/// Wishlist repository implementation
class WishlistRepositoryImpl implements WishlistRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;

  WishlistRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Wishlist>> getWishlist() async {
    try {
      final wishlistModel = await localDataSource.getCachedWishlist();
      if (wishlistModel != null) {
        return Right(wishlistModel.toEntity());
      } else {
        final emptyWishlist = Wishlist(items: []);
        return Right(emptyWishlist);
      }
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, Wishlist>> addToWishlist(String productId) async {
    try {
      final productJson = await remoteDataSource.getProductById(productId);
      final product = ProductModel.fromJson(productJson).toEntity();

      final wishlistResult = await getWishlist();
      if (wishlistResult.isLeft()) {
        return wishlistResult;
      }

      final currentWishlist = wishlistResult.getOrElse(() => Wishlist(items: []));

      if (currentWishlist.items.any((item) => item.product.id == product.id)) {
        return Right(currentWishlist);
      }

      final newItem = WishlistItem(
        product: product,
        addedAt: DateTime.now(),
      );

      final updatedItems = [...currentWishlist.items, newItem];

      final updatedWishlist = currentWishlist.copyWith(
        items: updatedItems,
      );

      final wishlistModel = WishlistModel.fromEntity(updatedWishlist);
      await localDataSource.cacheWishlist(wishlistModel);

      return Right(updatedWishlist);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to add to wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, Wishlist>> removeFromWishlist(String productId) async {
    try {
      final wishlistResult = await getWishlist();
      if (wishlistResult.isLeft()) {
        return wishlistResult;
      }

      final currentWishlist = wishlistResult.getOrElse(
            () => Wishlist(items: []),
      );

      final updatedItems = currentWishlist.items.where(
            (item) => item.product.id != productId,
      ).toList();

      final updatedWishlist = currentWishlist.copyWith(
        items: updatedItems,
      );

      final wishlistModel = WishlistModel.fromEntity(updatedWishlist);
      await localDataSource.cacheWishlist(wishlistModel);

      return Right(updatedWishlist);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to remove from wishlist: $e'));
    }
  }

  @override
  Future<Either<Failure, Wishlist>> clearWishlist() async {
    try {
      await localDataSource.clearWishlist();
      return Right(Wishlist(items: []));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to clear wishlist: $e'));
    }
  }
}






