import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../models/product_model.dart';

abstract class RemoteDataSource {
  Future<UserModel> login(String username, String password);
  Future<List<ProductModel>> getProducts({int limit = 10, int skip = 0});
  Future<ProductModel> getProductById(int id);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final Dio dio;

  RemoteDataSourceImpl(this.dio);

  @override
  Future<UserModel> login(String username, String password) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {'username': username, 'password': password},
      );
      // ignore: avoid_print
      print('✅ Login successful: ${response.data}');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      // ignore: avoid_print
      print('❌ Login failed: ${e.message}');
      throw Exception('Login failed: ${e.message}');
    }
  }

  @override
  Future<List<ProductModel>> getProducts({int limit = 10, int skip = 0}) async {
    try {
      final response = await dio.get(
        '/products',
        queryParameters: {'limit': limit, 'skip': skip},
      );
      return (response.data as List)
          .map((p) => ProductModel.fromJson(p as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Failed to load products: ${e.message}');
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await dio.get('/products/$id');
      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to load product: ${e.message}');
    }
  }
}
