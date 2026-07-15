import 'package:test/data/datasource/product_datasource.dart';
import 'package:test/data/models/product_response_model.dart';
import 'package:test/domain/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {

  final ProductDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<ProductResponseModel> getProducts({
    required int limit,
    required int skip,
  }) {

    return remoteDataSource.getProducts(
      limit: limit,
      skip: skip,
    );
  }
}