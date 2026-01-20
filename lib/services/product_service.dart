import 'package:dio/dio.dart';
import 'api_client.dart';
import '../models/product_model.dart';

class ProductService {
  final ApiClient _apiClient = ApiClient();

  Future<List<Product>> fetchProducts() async {
    try {
      final Response response = await _apiClient.dio.get('/products');

      final List data = response.data;
      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to fetch products');
    }
  }
}
