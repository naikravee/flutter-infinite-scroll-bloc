

import 'package:test/core/api/api_client.dart';
import 'package:test/data/models/product_response_model.dart';

class ProductDataSource {

  final ApiClient apiClient;

  ProductDataSource(this.apiClient);

  Future<ProductResponseModel> getProducts({required int limit, required int skip}) async {

    return apiClient.getData(limit: limit, skip: skip);
  }
}