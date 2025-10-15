import '../../domain/entities/cart_item.dart';

import 'product_model.dart';

class CartItemModel extends CartItem {
  const CartItemModel({required super.product, required super.quantity});

  // Convert JSON to CartItemModel
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
    );
  }

  // Convert CartItemModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'product': (product as ProductModel).toJson(),
      'quantity': quantity,
    };
  }
}
