

import 'package:get_it/get_it.dart';
import 'package:test/core/api/api_client.dart';
import 'package:test/data/datasource/product_datasource.dart';
import 'package:test/data/repo/product_repository_impl.dart';
import '../../domain/repository/product_repository.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {

  /// Services
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(),
  );

  /// Datasource
  sl.registerLazySingleton<ProductDataSource>(
    () => ProductDataSource(
      sl<ApiClient>(),
    ),
  );

  /// Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      sl<ProductDataSource>(),
    ),
  );
}