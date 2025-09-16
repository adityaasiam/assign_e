import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/cart.dart';
import '../../repositories/cart_repository.dart';

/// Use case for updating cart item
class UpdateCartItemUseCase {
  final CartRepository repository;

  UpdateCartItemUseCase(this.repository);

  /// Execute update cart item
  Future<Either<Failure, Cart>> call({
    required String cartItemId,
    required int quantity,
  }) async {
    // Validate input
    if (quantity < 0) {
      return const Left(ValidationFailure(
        message: 'Quantity cannot be negative',
      ));
    }

    if (quantity > 99) {
      return const Left(ValidationFailure(
        message: 'Quantity cannot exceed 99',
      ));
    }

    // Call repository
    return await repository.updateCartItem(
      cartItemId,
      quantity,
    );
  }
}