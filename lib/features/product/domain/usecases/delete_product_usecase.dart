import '../repositories/product_repository.dart';

class DeleteProductUseCase {
  final ProductRepository _repository;
  DeleteProductUseCase(this._repository);

  Future<bool> call(int id) => _repository.deleteProduct(id);
}
