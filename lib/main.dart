import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/localization/app_localizations.dart';
import 'core/localization/locale_cubit.dart';
import 'core/network/dio_client.dart';
import 'core/storage/local_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/cart/data/datasources/cart_local_datasource.dart';
import 'features/cart/data/datasources/cart_remote_datasource.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/catalog/data/datasources/catalog_local_datasource.dart';
import 'features/catalog/data/datasources/catalog_remote_datasource.dart';
import 'features/catalog/data/repositories/catalog_repository_impl.dart';
import 'features/catalog/presentation/cubit/catalog_cubit.dart';
import 'features/orders/data/repositories/orders_repository_impl.dart';
import 'features/orders/presentation/cubit/orders_cubit.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';
import 'features/splash/presentation/pages/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final storage = LocalStorageService(prefs);
  final dioClient = DioClient(storage);

  runApp(MyApp(storage: storage, dioClient: dioClient));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.storage,
    required this.dioClient,
  });

  final LocalStorageService storage;
  final DioClient dioClient;

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepositoryImpl(
      remote: AuthRemoteDataSourceImpl(dioClient.dummyJsonDio),
      local: AuthLocalDataSourceImpl(storage),
    );
    final catalogRepository = CatalogRepositoryImpl(
      remote: CatalogRemoteDataSourceImpl(dioClient.mealDbDio),
      local: CatalogLocalDataSourceImpl(storage),
    );
    final cartRepository = CartRepositoryImpl(
      local: CartLocalDataSourceImpl(storage),
      remote: CartRemoteDataSourceImpl(dioClient.dummyJsonDio),
    );
    final ordersRepository = OrdersRepositoryImpl(storage);
    final profileRepository = ProfileRepositoryImpl(
      dio: dioClient.dummyJsonDio,
      storage: storage,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit(storage)),
        BlocProvider(create: (_) => LocaleCubit(storage)),
        BlocProvider(create: (_) => AuthCubit(authRepository)),
        BlocProvider(create: (_) => CatalogCubit(catalogRepository)),
        BlocProvider(create: (_) => CartCubit(cartRepository)),
        BlocProvider(create: (_) => OrdersCubit(ordersRepository)),
        BlocProvider(create: (_) => ProfileCubit(profileRepository)),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Retail Store',
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: const SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
