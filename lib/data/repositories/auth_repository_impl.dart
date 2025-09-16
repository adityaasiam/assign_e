import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/user_model.dart';

/// Authentication repository implementation
class AuthRepositoryImpl implements AuthRepository {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userMap = await remoteDataSource.login(email, password);
      final userModel = UserModel.fromJson(userMap);
      return Right(userModel.toEntity());
    } catch (e) {
      return Left(UnknownFailure(message: 'Login failed: $e'));
    }
  }

  @override
  Future<Either<Failure, User>> register(String email, String password) async {
    try {
      final userMap = await remoteDataSource.register(email, password);
      final userModel = UserModel.fromJson(userMap);
      return Right(userModel.toEntity());
    } catch (e) {
      return Left(UnknownFailure(message: 'Register failed: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      // For now, we'll just clear local data
      // In a real implementation, you might call a logout API endpoint
      await localDataSource.clearUser();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(UnknownFailure(message: 'Logout failed: $e'));
    }
  }
}





















