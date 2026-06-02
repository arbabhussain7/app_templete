import '../../../../core/network/dio_client.dart';
import '../../../../config/constants/app_constants.dart';
import '../models/product_model.dart';

/// Remote data source — talks to the API
class ProductRemoteDataSource {
  final DioClient _dioClient;
  ProductRemoteDataSource(this._dioClient);

  // GET all products
  Future<List<ProductModel>> getProducts({int? page, int? limit}) async {
    final response = await _dioClient.get(
      ApiEndpoints.posts, // Change to your actual endpoint
      queryParameters: {
        if (page != null) '_page': page,
        if (limit != null) '_limit': limit,
      },
    );
    // Handle list response
    if (response is List) {
      return ProductModel.fromJsonList(response);
    }
    // Handle paginated response like { data: [...] }
    if (response is Map && response['data'] is List) {
      return ProductModel.fromJsonList(response['data'] as List);
    }
    return [];
  }

  // GET single product
  Future<ProductModel> getProductById(int id) async {
    final response = await _dioClient.get(ApiEndpoints.postById(id));
    return ProductModel.fromJson(response as Map<String, dynamic>);
  }

  // POST create product
  Future<ProductModel> createProduct(ProductModel product) async {
    final response = await _dioClient.post(
      ApiEndpoints.posts,
      data: product.toJson(),
    );
    return ProductModel.fromJson(response as Map<String, dynamic>);
  }

  // PUT update product
  Future<ProductModel> updateProduct(int id, ProductModel product) async {
    final response = await _dioClient.put(
      ApiEndpoints.postById(id),
      data: product.toJson(),
    );
    return ProductModel.fromJson(response as Map<String, dynamic>);
  }

  // DELETE product
  Future<bool> deleteProduct(int id) async {
    await _dioClient.delete(ApiEndpoints.postById(id));
    return true;
  }
}
