class ProductModel {
  final String id;
  final String name;
  final double price;
  final String image;
  final bool isHighlighted;
  final String description;
  final double rating;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.isHighlighted = false,
    this.description = '',
    this.rating = 4.5,
  });
}
