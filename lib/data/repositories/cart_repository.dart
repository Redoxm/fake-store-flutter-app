// ignore_for_file: avoid_print

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';

abstract class CartRepository {
  Future<void> addToCart(Product product, int quantity);
  Future<void> removeFromCart(int productId);
  Future<void> updateQuantity(int productId, int quantity);
  Future<List<CartItem>> getCart();
  Future<void> clearCart();
  Future<void> addToWishlist(Product product);
  Future<void> removeFromWishlist(int productId);
  Future<List<Product>> getWishlist();
}

//@Injectable(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  final SharedPreferences sharedPreferences;
  static const String _cartKey = 'cart_items';
  static const String _wishlistKey = 'wishlist_items';

  CartRepositoryImpl(this.sharedPreferences);

  @override
  Future<void> addToCart(Product product, int quantity) async {
    try {
      final cart = await getCart();

      final existingIndex = cart.indexWhere(
        (item) => item.product.id == product.id,
      );

      if (existingIndex >= 0) {
        final updated = CartItem(
          product: cart[existingIndex].product,
          quantity: cart[existingIndex].quantity + quantity,
        );
        cart[existingIndex] = updated;
      } else {
        cart.add(CartItem(product: product, quantity: quantity));
      }

      await _saveCart(cart);
      print('✅ Added to cart: ${product.title}');
    } catch (e) {
      print('❌ Error adding to cart: $e');
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
    try {
      final cart = await getCart();
      cart.removeWhere((item) => item.product.id == productId);
      await _saveCart(cart);
      print('✅ Removed from cart');
    } catch (e) {
      print('❌ Error removing from cart: $e');
    }
  }

  @override
  Future<void> updateQuantity(int productId, int quantity) async {
    try {
      final cart = await getCart();
      final index = cart.indexWhere((item) => item.product.id == productId);

      if (index >= 0) {
        if (quantity > 0) {
          cart[index] = CartItem(
            product: cart[index].product,
            quantity: quantity,
          );
        } else {
          cart.removeAt(index);
        }
        await _saveCart(cart);
        print('✅ Updated quantity');
      }
    } catch (e) {
      print('❌ Error updating quantity: $e');
    }
  }

  @override
  Future<List<CartItem>> getCart() async {
    try {
      final json = sharedPreferences.getString(_cartKey);
      if (json == null || json.isEmpty) return [];

      final List<dynamic> decoded = jsonDecode(json);
      final List<CartItem> items = [];

      for (var item in decoded) {
        try {
          final product = _productFromJson(item['product']);
          items.add(
            CartItem(product: product, quantity: item['quantity'] ?? 1),
          );
        } catch (e) {
          print('❌ Error parsing cart item: $e');
          continue;
        }
      }

      return items;
    } catch (e) {
      print('❌ Error loading cart: $e');
      return [];
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      await sharedPreferences.remove(_cartKey);
      print('✅ Cart cleared');
    } catch (e) {
      print('❌ Error clearing cart: $e');
    }
  }

  @override
  Future<void> addToWishlist(Product product) async {
    try {
      final wishlist = await getWishlist();

      if (!wishlist.any((p) => p.id == product.id)) {
        wishlist.add(product);
        await _saveWishlist(wishlist);
        print('✅ Added to wishlist: ${product.title}');
      } else {
        print('⚠️ Already in wishlist');
      }
    } catch (e) {
      print('❌ Error adding to wishlist: $e');
    }
  }

  @override
  Future<void> removeFromWishlist(int productId) async {
    try {
      final wishlist = await getWishlist();
      wishlist.removeWhere((p) => p.id == productId);
      await _saveWishlist(wishlist);
      print('✅ Removed from wishlist');
    } catch (e) {
      print('❌ Error removing from wishlist: $e');
    }
  }

  @override
  Future<List<Product>> getWishlist() async {
    try {
      final json = sharedPreferences.getString(_wishlistKey);
      if (json == null || json.isEmpty) return [];

      final List<dynamic> decoded = jsonDecode(json);
      final List<Product> products = [];

      for (var item in decoded) {
        try {
          products.add(_productFromJson(item));
        } catch (e) {
          print('❌ Error parsing wishlist item: $e');
          continue;
        }
      }

      return products;
    } catch (e) {
      print('❌ Error loading wishlist: $e');
      return [];
    }
  }

  Future<void> _saveCart(List<CartItem> cart) async {
    try {
      final json = jsonEncode(
        cart.map((item) {
          return {
            'product': _productToJson(item.product),
            'quantity': item.quantity,
          };
        }).toList(),
      );

      await sharedPreferences.setString(_cartKey, json);
      print('✅ Cart saved (${cart.length} items)');
    } catch (e) {
      print('❌ Error saving cart: $e');
    }
  }

  Future<void> _saveWishlist(List<Product> wishlist) async {
    try {
      final json = jsonEncode(wishlist.map((p) => _productToJson(p)).toList());
      await sharedPreferences.setString(_wishlistKey, json);
      print('✅ Wishlist saved (${wishlist.length} items)');
    } catch (e) {
      print('❌ Error saving wishlist: $e');
    }
  }

  // Helper to convert Product to JSON
  Map<String, dynamic> _productToJson(Product product) {
    return {
      'id': product.id,
      'title': product.title,
      'price': product.price,
      'description': product.description,
      'category': product.category,
      'image': product.image,
      'rating': {'rate': product.rating.rate, 'count': product.rating.count},
    };
  }

  // Helper to create Product from JSON
  Product _productFromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      price: (json['price'] as num).toDouble(),
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      rating: Rating(
        rate: ((json['rating']?['rate'] ?? 0) as num).toDouble(),
        count: json['rating']?['count'] ?? 0,
      ),
    );
  }
}
