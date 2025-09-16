import 'package:dartz/dartz.dart';
import '../../domain/entities/product.dart' hide ProductListResponse;
import '../../domain/entities/product_list_response.dart';
import '../../domain/repositories/product_repository.dart';
import '../../core/errors/failures.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/product_model.dart';

/// Product repository implementation
class ProductRepositoryImpl implements ProductRepository {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, ProductListResponse>> getProducts({
    int skip = 0,
    int limit = 20,
    String? category,
    String? brand,
  }) async {
    try {
      final productList = await remoteDataSource.getProducts(limit: limit, skip: skip);
      final products = productList.map((json) => ProductModel.fromJson(json).toEntity()).toList();
      return Right(ProductListResponse(
        products: products,
        total: products.length,
        skip: skip,
        limit: limit,
      ));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get products: $e'));
    }
  }

  @override
  Future<Either<Failure, Product>> getProductById(String id) async {
    try {
      final productJson = await remoteDataSource.getProductById(id);
      final product = ProductModel.fromJson(productJson).toEntity();
      return Right(product);
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to get product: $e'));
    }
  }

  @override
  Future<Either<Failure, ProductListResponse>> searchProducts({
    required String query,
    int skip = 0,
    int limit = 20,
  }) async {
    try {
      final productList = await remoteDataSource.searchProducts(query);
      final products = productList.map((json) => ProductModel.fromJson(json).toEntity()).toList();
      return Right(ProductListResponse(
        products: products,
        total: products.length,
        skip: skip,
        limit: limit,
      ));
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to search products: $e'));
    }
  }

  @override
  Future<Either<Failure, Product>> addProduct(Product product) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      final addedProductJson = await remoteDataSource.addProduct(productModel.toJson());
      final addedProduct = ProductModel.fromJson(addedProductJson).toEntity();
      return Right(addedProduct);
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to add product: $e'));
    }
  }

  @override
  Future<Either<Failure, Product>> updateProduct(Product product) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      final updatedProductJson = await remoteDataSource.updateProduct(productModel.toJson());
      final updatedProduct = ProductModel.fromJson(updatedProductJson).toEntity();
      return Right(updatedProduct);
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to update product: $e'));
    }
  }

  @override
  Future<Either<Failure, Product>> deleteProduct(String id) async {
    try {
      final deletedProductJson = await remoteDataSource.deleteProduct(id);
      final deletedProduct = ProductModel.fromJson(deletedProductJson).toEntity();
      return Right(deletedProduct);
    } catch (e) {
      return Left(UnknownFailure(message: 'Failed to delete product: $e'));
    }
  }
}