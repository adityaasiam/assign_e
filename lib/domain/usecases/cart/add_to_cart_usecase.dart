import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/cart.dart';
import '../../entities/cart_item.dart';
import '../../entities/product.dart';
import '../../repositories/cart_repository.dart';

/// Use case for adding product to cart
class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  /// Execute add to cart
  Future<Either<Failure, Cart>> call({
    required String productId,
    int quantity = 1,
  }) async {
    // Validate input
    if (productId.isEmpty) {
      return const Left(ValidationFailure(
        message: 'Product ID cannot be empty',
      ));
    }

    if (quantity <= 0) {
      return const Left(ValidationFailure(
        message: 'Quantity must be positive',
      ));
    }

    // Create CartItem
    final cartItem = CartItem(
      product: Product(
        id: productId,
        title: '',
        description: '',
        price: 0.0,
        discountPercentage: 0.0,
        rating: 0.0,
        stock: 1,
        brand: '',
        category: '',
        thumbnail: '',
        images: [],
      ),
      quantity: quantity,
    );

    // Call repository
    return await repository.addToCart(cartItem);
  }
}