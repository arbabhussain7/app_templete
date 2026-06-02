import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductUseCase {
  final ProductRepository _repository;
  GetProductUseCase(this._repository);

  Future<ProductEntity> call(int id) => _repository.getProductById(id);
}
