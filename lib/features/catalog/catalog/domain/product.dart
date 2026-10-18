enum ProductType { rental, sale }

class Product {
  final String id;
  final String name, description;
  final double price;
  final ProductType type;
  final Map<String, String> filterValues;

  const Product({
    required this.id, required this.name, required this.description,
    required this.price, required this.type, this.filterValues = const {},
  });
}