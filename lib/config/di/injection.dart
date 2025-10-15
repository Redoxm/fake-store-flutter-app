// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:fake_store_app/presentation/bloc/product/product_detail_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/remote_data_source.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/repositories/cart_repository.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/product/product_bloc.dart';
import '../../presentation/bloc/cart/cart_bloc.dart';
import '../../presentation/bloc/wishlist/wishlist_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // External: Dio
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  getIt.registerSingleton<Dio>(dio);

  // External: SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  // Data Source
  getIt.registerSingleton<RemoteDataSource>(RemoteDataSourceImpl(getIt<Dio>()));

  // Repositories
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(getIt<RemoteDataSource>()),
  );
  getIt.registerSingleton<ProductRepository>(
    ProductRepositoryImpl(getIt<RemoteDataSource>()),
  );
  getIt.registerSingleton<CartRepository>(
    CartRepositoryImpl(getIt<SharedPreferences>()),
  );

  // BLoCs
  getIt.registerSingleton<AuthBloc>(AuthBloc(getIt<AuthRepository>()));
  getIt.registerSingleton<ProductBloc>(ProductBloc(getIt<ProductRepository>()));
  getIt.registerSingleton<ProductDetailBloc>(
    ProductDetailBloc(getIt<ProductRepository>()),
  );
  getIt.registerSingleton<CartBloc>(CartBloc(getIt<CartRepository>()));
  getIt.registerSingleton<WishlistBloc>(WishlistBloc(getIt<CartRepository>()));

  print('✅ Dependencies configured successfully!');
}
