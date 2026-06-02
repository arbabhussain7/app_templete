import 'package:get/get.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/app_utils.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/get_product_usecase.dart';
import '../../domain/usecases/create_product_usecase.dart';
import '../../domain/usecases/update_product_usecase.dart';
import '../../domain/usecases/delete_product_usecase.dart';

enum ViewState { initial, loading, success, empty, error }

class ProductController extends GetxController {
  final GetProductsUseCase getProductsUseCase;
  final GetProductUseCase getProductUseCase;
  final CreateProductUseCase createProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  ProductController({
    required this.getProductsUseCase,
    required this.getProductUseCase,
    required this.createProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  });

  // ─── State ───────────────────────────────────────────────────
  final _state = ViewState.initial.obs;
  final _products = <ProductEntity>[].obs;
  final _selectedProduct = Rxn<ProductEntity>();
  final _errorMessage = ''.obs;
  final _isSubmitting = false.obs;

  // ─── Getters ─────────────────────────────────────────────────
  ViewState get state => _state.value;
  List<ProductEntity> get products => _products;
  ProductEntity? get selectedProduct => _selectedProduct.value;
  String get errorMessage => _errorMessage.value;
  bool get isSubmitting => _isSubmitting.value;
  bool get isLoading => _state.value == ViewState.loading;

  // ─── Pagination ──────────────────────────────────────────────
  int _currentPage = 1;
  bool _hasMore = true;
  final _isPaginating = false.obs;
  bool get isPaginating => _isPaginating.value;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  // ─── FETCH ALL ───────────────────────────────────────────────
  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _products.clear();
    }
    if (!_hasMore) return;

    _state.value = _products.isEmpty ? ViewState.loading : ViewState.success;
    _isPaginating.value = _products.isNotEmpty;

    try {
      final result = await getProductsUseCase(
        page: _currentPage,
        limit: 10,
      );

      if (result.isEmpty) {
        _hasMore = false;
        _state.value = _products.isEmpty ? ViewState.empty : ViewState.success;
      } else {
        _products.addAll(result);
        _currentPage++;
        _state.value = ViewState.success;
      }
    } on Failure catch (e) {
      _errorMessage.value = e.message;
      if (_products.isEmpty) _state.value = ViewState.error;
      AppUtils.showError(e.message);
    } catch (e) {
      _errorMessage.value = e.toString();
      if (_products.isEmpty) _state.value = ViewState.error;
    } finally {
      _isPaginating.value = false;
    }
  }

  // ─── FETCH BY ID ─────────────────────────────────────────────
  Future<void> fetchProductById(int id) async {
    _state.value = ViewState.loading;
    try {
      final product = await getProductUseCase(id);
      _selectedProduct.value = product;
      _state.value = ViewState.success;
    } on Failure catch (e) {
      _errorMessage.value = e.message;
      _state.value = ViewState.error;
      AppUtils.showError(e.message);
    }
  }

  // ─── CREATE ──────────────────────────────────────────────────
  Future<bool> createProduct(ProductEntity product) async {
    _isSubmitting.value = true;
    try {
      final created = await createProductUseCase(product);
      _products.insert(0, created);
      AppUtils.showSuccess('Product created successfully');
      return true;
    } on Failure catch (e) {
      AppUtils.showError(e.message);
      return false;
    } finally {
      _isSubmitting.value = false;
    }
  }

  // ─── UPDATE ──────────────────────────────────────────────────
  Future<bool> updateProduct(int id, ProductEntity product) async {
    _isSubmitting.value = true;
    try {
      final updated = await updateProductUseCase(id, product);
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) _products[index] = updated;
      _selectedProduct.value = updated;
      AppUtils.showSuccess('Product updated successfully');
      return true;
    } on Failure catch (e) {
      AppUtils.showError(e.message);
      return false;
    } finally {
      _isSubmitting.value = false;
    }
  }

  // ─── DELETE ──────────────────────────────────────────────────
  Future<bool> deleteProduct(int id) async {
    final confirm = await AppUtils.showConfirmDialog(
      title: 'Delete Product',
      message: 'Are you sure you want to delete this product?',
      confirmText: 'Delete',
      confirmColor: Get.theme.colorScheme.error,
    );
    if (confirm != true) return false;

    try {
      await deleteProductUseCase(id);
      _products.removeWhere((p) => p.id == id);
      AppUtils.showSuccess('Product deleted');
      return true;
    } on Failure catch (e) {
      AppUtils.showError(e.message);
      return false;
    }
  }

  // ─── REFRESH ─────────────────────────────────────────────────
  Future<void> refresh() => fetchProducts(refresh: true);

  // ─── Select ──────────────────────────────────────────────────
  void selectProduct(ProductEntity product) {
    _selectedProduct.value = product;
  }

  void clearSelected() => _selectedProduct.value = null;
}
