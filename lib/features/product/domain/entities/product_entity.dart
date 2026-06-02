/// Pure domain entity — no JSON, no Flutter, just business logic
class ProductEntity {
  final int? id;
  final String title;
  final String description;
  final double price;
  final String? imageUrl;
  final String? category;

  const ProductEntity({
    this.id,
    required this.title,
    required this.description,
    required this.price,
    this.imageUrl,
    this.category,
  });

  ProductEntity copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() =>
      'ProductEntity(id: $id, title: $title, price: $price)';
}
