import 'package:assign_emart/domain/entities/cart.dart';
import 'package:dartz/dartz.dart';

import '../../../core/errors/failures.dart';
import '../../repositories/cart_repository.dart';



/// Use case for getting cart
class GetCartUseCase {
  final CartRepository repository;

  GetCartUseCase(this.repository);

  /// Execute get cart
  Future<Either<Failure, Cart>> call() async {
    return await repository.getCart();
  }
}

