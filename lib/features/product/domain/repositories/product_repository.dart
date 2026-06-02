import '../entities/product_entity.dart';

/// Abstract interface — data layer implements this
abstract class ProductRepository {
  Future<List<ProductEntity>> getProducts({int? page, int? limit});
  Future<ProductEntity> getProductById(int id);
  Future<ProductEntity> createProduct(ProductEntity product);
  Future<ProductEntity> updateProduct(int id, ProductEntity product);
  Future<bool> deleteProduct(int id);
}
