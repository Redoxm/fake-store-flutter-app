import 'package:fake_store_app/domain/entities/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/product_repository.dart';
import 'product_event.dart';
import 'product_state.dart';

//@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  // For pagination
  int _currentPage = 0;
  final int _pageSize = 8;
  List<Product> _allProducts = [];

  ProductBloc(this.productRepository) : super(const ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<LoadMoreProducts>(_onLoadMoreProducts);
  }

  // Load initial products
  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoading());
    try {
      // Reset pagination
      _currentPage = 0;
      _allProducts = [];

      // Fetch first page
      final products = await productRepository.getProducts(
        limit: _pageSize,
        skip: 0,
      );

      _allProducts = products;

      emit(
        ProductLoaded(
          products: products,
          hasMoreProducts: products.length >= _pageSize,
        ),
      );
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  // Load more products (pagination)
  Future<void> _onLoadMoreProducts(
    LoadMoreProducts event,
    Emitter<ProductState> emit,
  ) async {
    final currentState = state;

    // Only load if already loaded and has more products
    if (currentState is! ProductLoaded) return;
    if (!currentState.hasMoreProducts) return;

    try {
      // Increment page
      _currentPage++;

      // Fetch next page
      final newProducts = await productRepository.getProducts(
        limit: _pageSize,
        skip: _currentPage * _pageSize,
      );

      // Add to existing products
      _allProducts.addAll(newProducts);

      emit(
        ProductLoaded(
          products: _allProducts,
          hasMoreProducts: newProducts.length >= _pageSize,
        ),
      );
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
