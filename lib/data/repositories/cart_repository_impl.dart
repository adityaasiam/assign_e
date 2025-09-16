import 'package:dartz/dartz.dart';
import 'package:assign_emart/domain/entities/cart.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/cart_model.dart';

/// Cart repository implementation
class CartRepositoryImpl implements CartRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;

  CartRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Cart>> getCart() async {
    try {
      final cartModel = await localDataSource.getCachedCart();
      if (cartModel != null) {
        return Right(cartModel.toEntity());
      } else {
        final emptyCart = Cart(
          items: [],
          lastUpdated: DateTime.now(),
        );
        return Right(emptyCart);
      }
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get cart: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> addToCart(CartItem item) async {
    try {
      // Get current cart
      final cartResult = await getCart();
      if (cartResult.isLeft()) {
        return cartResult;
      }

      final currentCart = cartResult.getOrElse(() => Cart(items: [], lastUpdated: DateTime.now()));

      // Check if product already exists in cart
      final existingItemIndex = currentCart.items.indexWhere(
            (cartItem) => cartItem.product.id == item.product.id,
      );

      List<CartItem> updatedItems;
      if (existingItemIndex != -1) {
        // Update existing item quantity
        final existingItem = currentCart.items[existingItemIndex];
        updatedItems = List.from(currentCart.items);
        updatedItems[existingItemIndex] = existingItem.copyWith(
          quantity: existingItem.quantity + item.quantity,
        );
      } else {
        // Add new item
        updatedItems = [...currentCart.items, item];
      }

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      // Save to local storage
      final cartModel = CartModel.fromEntity(updatedCart);
      await localDataSource.cacheCart(cartModel);

      return Right(updatedCart);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to add to cart: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> removeFromCart(String cartItemId) async {
    try {
      final cartResult = await getCart();
      if (cartResult.isLeft()) {
        return cartResult;
      }

      final currentCart = cartResult.getOrElse(() => Cart(items: [], lastUpdated: DateTime.now()));

      final updatedItems = currentCart.items.where(
            (item) => item.product.id != cartItemId,
      ).toList();

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      final cartModel = CartModel.fromEntity(updatedCart);
      await localDataSource.cacheCart(cartModel);

      return Right(updatedCart);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to remove from cart: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> updateCartItem(String cartItemId, int quantity) async {
    try {
      final cartResult = await getCart();
      if (cartResult.isLeft()) {
        return cartResult;
      }

      final currentCart = cartResult.getOrElse(() => Cart(items: [], lastUpdated: DateTime.now()));

      final updatedItems = currentCart.items.map((item) {
        if (item.product.id == cartItemId) {
          return item.copyWith(quantity: quantity);
        }
        return item;
      }).toList();

      final updatedCart = currentCart.copyWith(
        items: updatedItems,
        lastUpdated: DateTime.now(),
      );

      final cartModel = CartModel.fromEntity(updatedCart);
      await localDataSource.cacheCart(cartModel);

      return Right(updatedCart);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to update cart item: $e'));
    }
  }

  @override
  Future<Either<Failure, Cart>> clearCart() async {
    try {
      await localDataSource.clearCart();
      return Right(Cart(items: [], lastUpdated: DateTime.now()));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to clear cart: $e'));
    }
  }
}