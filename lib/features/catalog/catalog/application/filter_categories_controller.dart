import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/filter_category.dart';

part 'filter_categories_controller.g.dart';

@Riverpod(keepAlive: true)
class FilterCategoriesController extends _$FilterCategoriesController {
  @override
  List<FilterCategory> build() => [
    const FilterCategory(id: 'power', name: 'نوع الطاقة', options: ['كهربائي', 'ديزل', 'بنزين']),
  ];

  void add(FilterCategory c) => state = [...state, c];
  void update(FilterCategory c) => state = [for (final x in state) if (x.id == c.id) c else x];
  void remove(String id) => state = state.where((c) => c.id != id).toList();
}