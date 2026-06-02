import '../../domain/entities/product_entity.dart';

/// Data model — handles JSON serialization
class ProductModel extends ProductEntity {
  const ProductModel({
    super.id,
    required super.title,
    required super.description,
    required super.price,
    super.imageUrl,
    super.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int?,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? json['body']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['image']?.toString() ?? json['imageUrl']?.toString(),
      category: json['category']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'price': price,
      if (imageUrl != null) 'image': imageUrl,
      if (category != null) 'category': category,
    };
  }

  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      price: entity.price,
      imageUrl: entity.imageUrl,
      category: entity.category,
    );
  }

  static List<ProductModel> fromJsonList(List<dynamic> list) {
    return list
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  String toString() => 'ProductModel(id: $id, title: $title, price: $price)';
}
