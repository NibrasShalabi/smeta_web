import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/product.dart';

part 'products_controller.g.dart';

@Riverpod(keepAlive: true)
class ProductsController extends _$ProductsController {
  @override
  List<Product> build() => [
    const Product(id: 'p5', name: 'خلاطة إسمنت صناعية', description: 'خلاطة ديزل كبيرة، مناسبة لمشاريع طويلة المدى.', price: 3200, filterValues: {'power': 'ديزل'}),
    const Product(id: 'p6', name: 'مولد كهرباء 50 كيلو', description: 'مولد ديزل صناعي بسعة عالية.', price: 4500, filterValues: {'power': 'ديزل'}),
    const Product(id: 'p7', name: 'قاطعة حديد كهربائية', description: 'قاطعة دقيقة لأعمال التسليح.', price: 850, filterValues: {'power': 'كهربائي'}),
    const Product(id: 'p8', name: 'ضاغطة هواء صناعية', description: 'ضاغطة بنزين متنقلة لورش العمل.', price: 620, filterValues: {'power': 'بنزين'}),
  ];

  void add(Product p) => state = [...state, p];
  void update(Product p) => state = [for (final x in state) if (x.id == p.id) p else x];
  void remove(String id) => state = state.where((p) => p.id != id).toList();
}