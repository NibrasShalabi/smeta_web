import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/product.dart';

part 'products_controller.g.dart';

@Riverpod(keepAlive: true)
class ProductsController extends _$ProductsController {
  @override
  List<Product> build() => [
    const Product(id: 'p1', name: 'مولد كهرباء 20 كيلو', description: 'مولد ديزل صامت، مناسب لمواقع البناء المتوسطة.', price: 80, type: ProductType.rental, filterValues: {'power': 'ديزل'}),
    const Product(id: 'p2', name: 'رافعة برجية صغيرة', description: 'رافعة كهربائية لمشاريع الفلل والعمائر المنخفضة.', price: 220, type: ProductType.rental, filterValues: {'power': 'كهربائي'}),
    const Product(id: 'p3', name: 'خلاطة إسمنت', description: 'خلاطة بنزين متنقلة، سهلة النقل بين المواقع.', price: 35, type: ProductType.rental, filterValues: {'power': 'بنزين'}),
    const Product(id: 'p4', name: 'ضاغطة هواء', description: 'ضاغطة كهربائية لأعمال التشطيب والدهان.', price: 25, type: ProductType.rental, filterValues: {'power': 'كهربائي'}),
    const Product(id: 'p5', name: 'خلاطة إسمنت صناعية', description: 'خلاطة ديزل كبيرة، مناسبة لمشاريع طويلة المدى.', price: 3200, type: ProductType.sale),
    const Product(id: 'p6', name: 'مولد كهرباء 50 كيلو', description: 'مولد ديزل صناعي بسعة عالية.', price: 4500, type: ProductType.sale),
    const Product(id: 'p7', name: 'قاطعة حديد كهربائية', description: 'قاطعة دقيقة لأعمال التسليح.', price: 850, type: ProductType.sale),
    const Product(id: 'p8', name: 'ضاغطة هواء صناعية', description: 'ضاغطة بنزين متنقلة لورش العمل.', price: 620, type: ProductType.sale),
  ];

  void add(Product p) => state = [...state, p];
  void update(Product p) => state = [for (final x in state) if (x.id == p.id) p else x];
  void remove(String id) => state = state.where((p) => p.id != id).toList();
}