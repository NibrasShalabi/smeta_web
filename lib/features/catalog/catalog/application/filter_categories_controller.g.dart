// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_categories_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FilterCategoriesController)
final filterCategoriesControllerProvider =
    FilterCategoriesControllerProvider._();

final class FilterCategoriesControllerProvider
    extends
        $NotifierProvider<FilterCategoriesController, List<FilterCategory>> {
  FilterCategoriesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filterCategoriesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filterCategoriesControllerHash();

  @$internal
  @override
  FilterCategoriesController create() => FilterCategoriesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<FilterCategory> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<FilterCategory>>(value),
    );
  }
}

String _$filterCategoriesControllerHash() =>
    r'ff14d1c87b9074ffccef87fe6f98694dfc7502e8';

abstract class _$FilterCategoriesController
    extends $Notifier<List<FilterCategory>> {
  List<FilterCategory> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<FilterCategory>, List<FilterCategory>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<FilterCategory>, List<FilterCategory>>,
              List<FilterCategory>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
