// lib/domain/repositories/product_repository.dart
import 'package:dartz/dartz.dart';
import '../entities/product.dart' hide ProductListResponse;
import '../entities/product_list_response.dart';
import '../../core/errors/failures.dart';

abstract class ProductRepository {
  Future<Either<Failure, ProductListResponse>> getProducts({
    int skip = 0,
    int limit = 20,
    String? category,
    String? brand,
  });
  Future<Either<Failure, Product>> getProductById(String id);
  Future<Either<Failure, ProductListResponse>> searchProducts({
    required String query,
    int skip = 0,
    int limit = 20,
  });
  Future<Either<Failure, Product>> addProduct(Product product);
  Future<Either<Failure, Product>> updateProduct(Product product);
  Future<Either<Failure, Product>> deleteProduct(String id);
}
