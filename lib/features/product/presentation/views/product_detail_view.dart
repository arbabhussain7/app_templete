import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../config/constants/app_text_styles.dart';
import '../../../../config/routes/app_pages.dart';
import '../controllers/product_controller.dart';
import '../../../../core/utils/app_utils.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Get.toNamed(AppRoutes.editProduct),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final product = controller.selectedProduct;
              if (product?.id != null) {
                final deleted = await controller.deleteProduct(product!.id!);
                if (deleted) Get.back();
              }
            },
          ),
        ],
      ),
      body: Obx(() {
        final product = controller.selectedProduct;
        if (product == null) {
          return const Center(child: Text('No product selected'));
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (product.imageUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    product.imageUrl!,
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 240,
                      color: Colors.grey[200],
                      child: const Icon(Icons.image_not_supported, size: 64),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(product.title, style: AppTextStyles.headlineMedium),
                  ),
                  Text(
                    AppUtils.formatPrice(product.price),
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
              if (product.category != null) ...[
                const SizedBox(height: 8),
                Chip(label: Text(product.category!)),
              ],
              const SizedBox(height: 16),
              Text('Description', style: AppTextStyles.titleLarge),
              const SizedBox(height: 8),
              Text(product.description, style: AppTextStyles.bodyLarge),
            ],
          ),
        );
      }),
    );
  }
}
