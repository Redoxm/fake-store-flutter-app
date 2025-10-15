import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

// Load initial products
class LoadProducts extends ProductEvent {
  const LoadProducts();
}

// Load more products (when user scrolls)
class LoadMoreProducts extends ProductEvent {
  const LoadMoreProducts();
}
