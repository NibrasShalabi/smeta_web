class CartEntry {
  final String productId;
  final String name;
  final double price;
  final int quantity;

  const CartEntry({required this.productId, required this.name, required this.price, required this.quantity});

  String get key => productId;
  double get lineTotal => price * quantity;

  CartEntry copyWith({int? quantity}) =>
      CartEntry(productId: productId, name: name, price: price, quantity: quantity ?? this.quantity);
}
