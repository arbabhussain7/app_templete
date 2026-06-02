import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/utils/app_utils.dart';
import '../../domain/entities/product_entity.dart';
import '../controllers/product_controller.dart';

class ProductFormView extends StatefulWidget {
  final bool isEdit;
  const ProductFormView({super.key, this.isEdit = false});

  @override
  State<ProductFormView> createState() => _ProductFormViewState();
}

class _ProductFormViewState extends State<ProductFormView> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageController = TextEditingController();
  final _categoryController = TextEditingController();

  late final ProductController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<ProductController>();
    if (widget.isEdit && _controller.selectedProduct != null) {
      final p = _controller.selectedProduct!;
      _titleController.text = p.title;
      _descController.text = p.description;
      _priceController.text = p.price.toString();
      _imageController.text = p.imageUrl ?? '';
      _categoryController.text = p.category ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    AppUtils.unfocus();
    if (!_formKey.currentState!.validate()) return;

    final product = ProductEntity(
      id: widget.isEdit ? _controller.selectedProduct?.id : null,
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      price: double.tryParse(_priceController.text) ?? 0.0,
      imageUrl: _imageController.text.trim().isEmpty ? null : _imageController.text.trim(),
      category: _categoryController.text.trim().isEmpty ? null : _categoryController.text.trim(),
    );

    bool success;
    if (widget.isEdit && product.id != null) {
      success = await _controller.updateProduct(product.id!, product);
    } else {
      success = await _controller.createProduct(product);
    }
    if (success) Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Product' : 'Add Product'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'Title',
                hint: 'Enter product title',
                controller: _titleController,
                validator: (v) => AppUtils.validateRequired(v, fieldName: 'Title'),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Description',
                hint: 'Enter description',
                controller: _descController,
                maxLines: 3,
                validator: (v) => AppUtils.validateRequired(v, fieldName: 'Description'),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Price',
                hint: '0.00',
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Price is required';
                  if (double.tryParse(v) == null) return 'Enter a valid price';
                  return null;
                },
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Image URL (optional)',
                hint: 'https://...',
                controller: _imageController,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Category (optional)',
                hint: 'e.g. Electronics',
                controller: _categoryController,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 32),
              Obx(() => AppButton(
                text: widget.isEdit ? 'Update Product' : 'Create Product',
                onPressed: _submit,
                isLoading: _controller.isSubmitting,
              )),
            ],
          ),
        ),
      ),
    );
  }
}
