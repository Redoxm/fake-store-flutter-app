import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/cart_repository.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

//@injectable
class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final CartRepository cartRepository;

  WishlistBloc(this.cartRepository) : super(const WishlistInitial()) {
    on<LoadWishlist>(_onLoadWishlist);
    on<AddToWishlist>(_onAddToWishlist);
    on<RemoveFromWishlist>(_onRemoveFromWishlist);
  }

  // Load wishlist from storage
  Future<void> _onLoadWishlist(
    LoadWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    emit(const WishlistLoading());
    try {
      final products = await cartRepository.getWishlist();
      emit(WishlistLoaded(products));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  // Add product to wishlist
  Future<void> _onAddToWishlist(
    AddToWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    try {
      await cartRepository.addToWishlist(event.product);
      final products = await cartRepository.getWishlist();
      emit(WishlistLoaded(products));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  // Remove product from wishlist
  Future<void> _onRemoveFromWishlist(
    RemoveFromWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    try {
      await cartRepository.removeFromWishlist(event.productId);
      final products = await cartRepository.getWishlist();
      emit(WishlistLoaded(products));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }
}
