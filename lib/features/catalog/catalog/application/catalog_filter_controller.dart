import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'catalog_filter_controller.g.dart';

class CatalogFilterState {
  final Map<String, String?> values;
  final RangeValues priceRange;
  const CatalogFilterState({this.values = const {}, this.priceRange = const RangeValues(0, 500)});

  CatalogFilterState copyWith({Map<String, String?>? values, RangeValues? priceRange}) =>
      CatalogFilterState(values: values ?? this.values, priceRange: priceRange ?? this.priceRange);
}

@riverpod
class CatalogFilterController extends _$CatalogFilterController {
  @override
  CatalogFilterState build() => const CatalogFilterState();

  void setValue(String categoryId, String? value) {
    final updated = {...state.values};
    value == null ? updated.remove(categoryId) : updated[categoryId] = value;
    state = state.copyWith(values: updated);
  }

  void setPriceRange(RangeValues range) => state = state.copyWith(priceRange: range);
}