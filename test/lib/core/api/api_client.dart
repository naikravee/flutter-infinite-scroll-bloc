import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test/data/models/product_response_model.dart';

class ApiClient {
  
  final baseUrl = "https://dummyjson.com/products";

  Future<ProductResponseModel> getData({required int limit, required int skip}) async {
    // Simulate an API call
    final response = await http.get(Uri.parse('$baseUrl?limit=$limit&skip=$skip'));

    if (response.statusCode == 200) {
      return ProductResponseModel.fromJson(jsonDecode(response.body));
    } 
      throw Exception('Failed to load data');
  }
}