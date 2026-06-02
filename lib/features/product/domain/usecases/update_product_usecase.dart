import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository _repository;
  UpdateProductUseCase(this._repository);

  Future<ProductEntity> call(int id, ProductEntity product) =>
      _repository.updateProduct(id, product);
}
