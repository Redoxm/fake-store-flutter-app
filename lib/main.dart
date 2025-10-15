import 'package:fake_store_app/presentation/bloc/product/product_detail_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/di/injection.dart';
import 'config/router/app_router.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/product/product_bloc.dart';
import 'presentation/bloc/cart/cart_bloc.dart';
import 'presentation/bloc/wishlist/wishlist_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => getIt<AuthBloc>()),
        BlocProvider<ProductBloc>(create: (_) => getIt<ProductBloc>()),
        BlocProvider<ProductDetailBloc>(
          create: (_) => getIt<ProductDetailBloc>(),
        ),
        BlocProvider<CartBloc>(create: (_) => getIt<CartBloc>()),
        BlocProvider<WishlistBloc>(create: (_) => getIt<WishlistBloc>()),
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        title: 'Fake Store',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, primarySwatch: Colors.amber),
      ),
    );
  }
}
