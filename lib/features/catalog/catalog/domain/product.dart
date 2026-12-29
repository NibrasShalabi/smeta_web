enum ProductType { rental, sale }

class Product {
  final String id;
  final String name, description;
  final double price; // بالدولار
  final ProductType type;
  final Map<String, String> filterValues;
  final String? imageUrl; // Cloudinary لاحقاً

  const Product({
    required this.id, required this.name, required this.description,
    required this.price, required this.type, this.filterValues = const {}, this.imageUrl,
  });

  String get route => '${type == ProductType.rental ? '/rental' : '/sales'}/$id';
}
