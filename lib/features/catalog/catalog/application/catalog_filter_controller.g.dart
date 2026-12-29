// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// فلتر مستقل لكل نوع (تأجير / بيع).

@ProviderFor(CatalogFilterController)
final catalogFilterControllerProvider = CatalogFilterControllerFamily._();

/// فلتر مستقل لكل نوع (تأجير / بيع).
final class CatalogFilterControllerProvider
    extends $NotifierProvider<CatalogFilterController, CatalogFilterState> {
  /// فلتر مستقل لكل نوع (تأجير / بيع).
  CatalogFilterControllerProvider._({
    required CatalogFilterControllerFamily super.from,
    required ProductType super.argument,
  }) : super(
         retry: null,
         name: r'catalogFilterControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$catalogFilterControllerHash();

  @override
  String toString() {
    return r'catalogFilterControllerProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is CatalogFilterControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$catalogFilterControllerHash() =>
    r'edeb6e89c7312657192cfba5ee3a959e16b52d80';

/// فلتر مستقل لكل نوع (تأجير / بيع).

final class CatalogFilterControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CatalogFilterController,
          CatalogFilterState,
          CatalogFilterState,
          CatalogFilterState,
          ProductType
        > {
  CatalogFilterControllerFamily._()
    : super(
        retry: null,
        name: r'catalogFilterControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// فلتر مستقل لكل نوع (تأجير / بيع).

  CatalogFilterControllerProvider call(ProductType type) =>
      CatalogFilterControllerProvider._(argument: type, from: this);

  @override
  String toString() => r'catalogFilterControllerProvider';
}

/// فلتر مستقل لكل نوع (تأجير / بيع).

abstract class _$CatalogFilterController extends $Notifier<CatalogFilterState> {
  late final _$args = ref.$arg as ProductType;
  ProductType get type => _$args;

  CatalogFilterState build(ProductType type);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// منتجات النوع بعد الفلترة والبحث والترتيب.

@ProviderFor(filteredProducts)
final filteredProductsProvider = FilteredProductsFamily._();

/// منتجات النوع بعد الفلترة والبحث والترتيب.

final class FilteredProductsProvider
    extends $FunctionalProvider<List<Product>, List<Product>, List<Product>>
    with $Provider<List<Product>> {
  /// منتجات النوع بعد الفلترة والبحث والترتيب.
  FilteredProductsProvider._({
    required FilteredProductsFamily super.from,
    required ProductType super.argument,
  }) : super(
         retry: null,
         name: r'filteredProductsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$filteredProductsHash();

  @override
  String toString() {
    return r'filteredProductsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<Product>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Product> create(Ref ref) {
    final argument = this.argument as ProductType;
    return filteredProducts(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Product> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Product>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FilteredProductsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$filteredProductsHash() => r'ace0b842de3badb5a3356b24a455dd9255551846';

/// منتجات النوع بعد الفلترة والبحث والترتيب.

final class FilteredProductsFamily extends $Family
    with $FunctionalFamilyOverride<List<Product>, ProductType> {
  FilteredProductsFamily._()
    : super(
        retry: null,
        name: r'filteredProductsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// منتجات النوع بعد الفلترة والبحث والترتيب.

  FilteredProductsProvider call(ProductType type) =>
      FilteredProductsProvider._(argument: type, from: this);

  @override
  String toString() => r'filteredProductsProvider';
}
