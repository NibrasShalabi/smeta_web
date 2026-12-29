import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/product.dart';
import 'products_controller.dart';

part 'catalog_filter_controller.g.dart';

enum CatalogSort { newest, priceLow, priceHigh }

class CatalogFilterState {
  final Map<String, String> values;
  final String query;
  final CatalogSort sort;
  const CatalogFilterState({this.values = const {}, this.query = '', this.sort = CatalogSort.newest});

  bool get isActive => values.isNotEmpty || query.isNotEmpty;

  CatalogFilterState copyWith({Map<String, String>? values, String? query, CatalogSort? sort}) =>
      CatalogFilterState(values: values ?? this.values, query: query ?? this.query, sort: sort ?? this.sort);
}

/// فلتر مستقل لكل نوع (تأجير / بيع).
@riverpod
class CatalogFilterController extends _$CatalogFilterController {
  @override
  CatalogFilterState build(ProductType type) => const CatalogFilterState();

  void setValue(String categoryId, String? value) {
    final updated = {...state.values};
    value == null ? updated.remove(categoryId) : updated[categoryId] = value;
    state = state.copyWith(values: updated);
  }

  void setQuery(String q) => state = state.copyWith(query: q.trim());
  void setSort(CatalogSort s) => state = state.copyWith(sort: s);
  void reset() => state = CatalogFilterState(sort: state.sort);
}

/// منتجات النوع بعد الفلترة والبحث والترتيب.
@riverpod
List<Product> filteredProducts(Ref ref, ProductType type) {
  final f = ref.watch(catalogFilterControllerProvider(type));
  final all = ref.watch(productsControllerProvider);
  final q = f.query.toLowerCase();
  final list = [
    for (final (i, p) in all.indexed)
      if (p.type == type &&
          f.values.entries.every((e) => p.filterValues[e.key] == e.value) &&
          (q.isEmpty || p.name.toLowerCase().contains(q) || p.description.toLowerCase().contains(q)))
        (i, p),
  ];
  list.sort((a, b) => switch (f.sort) {
        CatalogSort.newest => b.$1.compareTo(a.$1),
        CatalogSort.priceLow => a.$2.price.compareTo(b.$2.price),
        CatalogSort.priceHigh => b.$2.price.compareTo(a.$2.price),
      });
  return [for (final e in list) e.$2];
}
