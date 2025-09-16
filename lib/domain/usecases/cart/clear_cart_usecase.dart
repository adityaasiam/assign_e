import 'package:dartz/dartz.dart';
import 'package:assign_emart/core/errors/failures.dart';
import 'package:assign_emart/core/usecases/no_params.dart';
import 'package:assign_emart/domain/repositories/cart_repository.dart';
import 'package:assign_emart/domain/entities/cart.dart';

class ClearCartUseCase {
  final CartRepository repository;

  ClearCartUseCase(this.repository);

  Future<Either<Failure, Cart>> call(NoParams params) async {
    return await repository.clearCart();
  }
}
