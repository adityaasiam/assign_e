import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/cart_repository.dart';
import '../../entities/cart.dart';

/// Use case for removing an item from the cart
class RemoveFromCartUseCase {
  final CartRepository repository;

  RemoveFromCartUseCase(this.repository);

  /// Execute remove item from cart
  Future<Either<Failure, Cart>> call(String cartItemId) async {
    return await repository.removeFromCart(cartItemId);
  }
}