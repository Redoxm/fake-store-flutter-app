import '../datasources/remote_data_source.dart';
import '../../domain/entities/product.dart';

// Abstract interface
abstract class ProductRepository {
  Future<List<Product>> getProducts({int limit = 10, int skip = 0});
  Future<Product> getProductById(int id);
}

// Implementation
//@Injectable(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final RemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getProducts({int limit = 10, int skip = 0}) {
    return remoteDataSource.getProducts(limit: limit, skip: skip);
  }

  @override
  Future<Product> getProductById(int id) {
    return remoteDataSource.getProductById(id);
  }
}
