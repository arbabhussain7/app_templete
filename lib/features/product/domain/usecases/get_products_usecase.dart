import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository _repository;
  GetProductsUseCase(this._repository);

  Future<List<ProductEntity>> call({int? page, int? limit}) {
    return _repository.getProducts(page: page, limit: limit);
  }
}
