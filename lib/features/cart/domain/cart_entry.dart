class CartEntry {
  final String name;
  final double price;
  final String priceUnit; // فاضي للبيع، "/ يوم" للتأجير
  final int quantity;

  const CartEntry({required this.name, required this.price, required this.priceUnit, required this.quantity});

  CartEntry copyWith({int? quantity}) =>
      CartEntry(name: name, price: price, priceUnit: priceUnit, quantity: quantity ?? this.quantity);
}