import 'package:get/get.dart';
import '../../features/product/presentation/controllers/product_controller.dart';
import '../../features/product/presentation/views/product_list_view.dart';
import '../../features/product/presentation/views/product_detail_view.dart';
import '../../features/product/presentation/views/product_form_view.dart';
import '../../features/product/data/datasources/product_remote_datasource.dart';
import '../../features/product/data/repositories/product_repository_impl.dart';
import '../../features/product/domain/usecases/get_products_usecase.dart';
import '../../features/product/domain/usecases/get_product_usecase.dart';
import '../../features/product/domain/usecases/create_product_usecase.dart';
import '../../features/product/domain/usecases/update_product_usecase.dart';
import '../../features/product/domain/usecases/delete_product_usecase.dart';
import '../../core/network/dio_client.dart';

// Views
import '../../features/splash/splash_view.dart';

part 'app_routes.dart';

abstract class AppPages {
  AppPages._();

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.productList,
      page: () => const ProductListView(),
      binding: BindingsBuilder(() {
        // Dependency Injection
        final dioClient = Get.find<DioClient>();
        final remoteDataSource = ProductRemoteDataSource(dioClient);
        final repository = ProductRepositoryImpl(remoteDataSource);
        Get.lazyPut(() => GetProductsUseCase(repository));
        Get.lazyPut(() => GetProductUseCase(repository));
        Get.lazyPut(() => CreateProductUseCase(repository));
        Get.lazyPut(() => UpdateProductUseCase(repository));
        Get.lazyPut(() => DeleteProductUseCase(repository));
        Get.lazyPut(() => ProductController(
          getProductsUseCase: Get.find(),
          getProductUseCase: Get.find(),
          createProductUseCase: Get.find(),
          updateProductUseCase: Get.find(),
          deleteProductUseCase: Get.find(),
        ));
      }),
    ),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => const ProductDetailView(),
    ),
    GetPage(
      name: AppRoutes.addProduct,
      page: () => const ProductFormView(),
    ),
    GetPage(
      name: AppRoutes.editProduct,
      page: () => const ProductFormView(isEdit: true),
    ),
  ];
}
