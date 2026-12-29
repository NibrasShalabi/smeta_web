class CartEntry {
  final String name;
  final double price;
  final String priceUnit; // فاضي للبيع، "/ يوم" للتأجير
  final int quantity;
  final int days; // للتأجير بس، 1 للبيع

  const CartEntry({required this.name, required this.price, required this.priceUnit, required this.quantity, this.days = 1});

  /// نفس المنتج بعدد أيام مختلف = سطر منفصل.
  String get key => '$name|$days';
  double get lineTotal => price * quantity * days;

  CartEntry copyWith({int? quantity}) =>
      CartEntry(name: name, price: price, priceUnit: priceUnit, quantity: quantity ?? this.quantity, days: days);
}
