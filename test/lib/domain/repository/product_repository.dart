
import 'package:test/data/models/product_response_model.dart';

abstract class ProductRepository {
  Future<ProductResponseModel> getProducts({
    required int limit,
    required int skip,
  });
}