import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/routes/app_pages.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loader.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refresh,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addProduct),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        switch (controller.state) {
          case ViewState.loading:
            return const AppLoader();
          case ViewState.error:
            return AppErrorWidget(
              message: controller.errorMessage,
              onRetry: controller.refresh,
            );
          case ViewState.empty:
            return const EmptyWidget(message: 'No products found');
          default:
            return RefreshIndicator(
              onRefresh: controller.refresh,
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.metrics.pixels ==
                      notification.metrics.maxScrollExtent) {
                    controller.fetchProducts();
                  }
                  return false;
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.products.length + (controller.isPaginating ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == controller.products.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: AppLoader(),
                      );
                    }
                    final product = controller.products[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        controller.selectProduct(product);
                        Get.toNamed(AppRoutes.productDetail);
                      },
                      onDelete: () => controller.deleteProduct(product.id!),
                      onEdit: () {
                        controller.selectProduct(product);
                        Get.toNamed(AppRoutes.editProduct);
                      },
                    );
                  },
                ),
              ),
            );
        }
      }),
    );
  }
}
