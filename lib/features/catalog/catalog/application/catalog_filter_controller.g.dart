// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CatalogFilterController)
final catalogFilterControllerProvider = CatalogFilterControllerProvider._();

final class CatalogFilterControllerProvider
    extends $NotifierProvider<CatalogFilterController, CatalogFilterState> {
  CatalogFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'catalogFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$catalogFilterControllerHash();

  @$internal
  @override
  CatalogFilterController create() => CatalogFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CatalogFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CatalogFilterState>(value),
    );
  }
}

String _$catalogFilterControllerHash() =>
    r'027019daa41bdb49632e1bc59f6da59f515912aa';

abstract class _$CatalogFilterController extends $Notifier<CatalogFilterState> {
  CatalogFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CatalogFilterState, CatalogFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CatalogFilterState, CatalogFilterState>,
              CatalogFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
