import 'package:equatable/equatable.dart';
import '../../../domain/entities/product.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

// Initial state
class ProductInitial extends ProductState {
  const ProductInitial();
}

// Loading state
class ProductLoading extends ProductState {
  const ProductLoading();
}

// Loaded state (with products and pagination info)
class ProductLoaded extends ProductState {
  final List<Product> products;
  final bool hasMoreProducts; // Are there more products to load?

  const ProductLoaded({required this.products, this.hasMoreProducts = true});

  @override
  List<Object> get props => [products, hasMoreProducts];
}

// Error state
class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object> get props => [message];
}
