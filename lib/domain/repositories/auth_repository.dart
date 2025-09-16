// lib/domain/repositories/auth_repository.dart
import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password);
  Future<Either<Failure, User>> register(String email, String password);
  Future<Either<Failure, void>> logout();
}

// Example: Hardcoded products from DummyJSON API
final List<Map<String, dynamic>> dummyProducts = [
  {
    'id': '1',
    'title': 'iPhone 15',
    'description': 'Latest iPhone with advanced features',
    'price': 999.99,
    'discount': 12.96,
    'stock': 50,
    'brand': 'Apple',
    'category': 'smartphones',
    'thumbnail': 'https://dummyjson.com/image1.jpg',
    'images': [
      'https://dummyjson.com/image1.jpg',
      'https://dummyjson.com/image2.jpg',
    ],
  },
  {
    'id': '2',
    'title': 'Samsung Galaxy S23',
    'description': 'Flagship Samsung phone with great camera',
    'price': 899.99,
    'discount': 10.0,
    'stock': 40,
    'brand': 'Samsung',
    'category': 'smartphones',
    'thumbnail': 'https://dummyjson.com/image3.jpg',
    'images': [
      'https://dummyjson.com/image3.jpg',
      'https://dummyjson.com/image4.jpg',
    ],
  },
];
