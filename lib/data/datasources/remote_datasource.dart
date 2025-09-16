// lib/data/datasources/remote_datasource.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import '../models/cart_model.dart';
import '../models/wishlist_model.dart';

abstract class RemoteDataSource {
  // Auth
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> register(String email, String password);

  // Products (example signatures - adapt as needed)
  Future<List<Map<String, dynamic>>> getProducts({int limit = 20, int skip = 0});
  Future<Map<String, dynamic>> getProductById(String id);
  Future<List<Map<String, dynamic>>> searchProducts(String query);
  Future<Map<String, dynamic>> addProduct(Map<String, dynamic> product);
  Future<Map<String, dynamic>> updateProduct(Map<String, dynamic> product);
  Future<Map<String, dynamic>> deleteProduct(String id);
  Future<List<String>> getCategories();
  Future<List<Map<String, dynamic>>> getProductsSorted(String sortBy);

  // Cart remote sync (optional)
  Future<void> syncCart(CartModel cart);
  Future<CartModel> getRemoteCart();

  // Wishlist remote sync (optional)
  Future<void> syncWishlist(WishlistModel wishlist);
  Future<WishlistModel> getRemoteWishlist();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final FirebaseFirestore firestore;
  final http.Client httpClient;

  RemoteDataSourceImpl({required this.firestore, required this.httpClient});

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    // Placeholder — implement your API / firebase auth call
    // For now return an example map
    return {'id': 'user123', 'email': email};
  }

  @override
  Future<Map<String, dynamic>> register(String email, String password) async {
    // Placeholder
    return {'id': 'user123', 'email': email};
  }

  @override
  Future<List<Map<String, dynamic>>> getProducts({int limit = 20, int skip = 0}) async {
    // TODO: Implement API call
    return [];
  }

  @override
  Future<Map<String, dynamic>> getProductById(String id) async {
    // TODO: Implement API call
    return {};
  }

  @override
  Future<List<Map<String, dynamic>>> searchProducts(String query) async {
    // TODO: Implement API call
    return [];
  }

  @override
  Future<Map<String, dynamic>> addProduct(Map<String, dynamic> product) async {
    // TODO: Implement API call
    return {};
  }

  @override
  Future<Map<String, dynamic>> updateProduct(Map<String, dynamic> product) async {
    // TODO: Implement API call
    return {};
  }

  @override
  Future<Map<String, dynamic>> deleteProduct(String id) async {
    // TODO: Implement API call
    return {};
  }

  @override
  Future<List<String>> getCategories() async {
    final firestore = FirebaseFirestore.instance;
    final snapshot = await firestore.collection('categories').get();
    // Each document should have a 'name' field
    final categories = snapshot.docs
        .map((doc) => doc.data()['name']?.toString() ?? '')
        .where((name) => name.isNotEmpty)
        .toList();
    return categories;
  }

  @override
  Future<List<Map<String, dynamic>>> getProductsSorted(String sortBy) async {
    // TODO: Implement API call
    return [];
  }

  @override
  Future<void> syncCart(CartModel cart) async {
    // Optional: implement remote sync
    return;
  }

  @override
  Future<CartModel> getRemoteCart() async {
    // Placeholder
    return CartModel(items: [], lastUpdated: DateTime.now());
  }

  @override
  Future<void> syncWishlist(WishlistModel wishlist) async {
    return;
  }

  @override
  Future<WishlistModel> getRemoteWishlist() async {
    return WishlistModel(items: [], lastUpdated: DateTime.now());
  }
}
