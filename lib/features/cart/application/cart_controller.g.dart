// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CartController)
final cartControllerProvider = CartControllerProvider._();

final class CartControllerProvider
    extends $NotifierProvider<CartController, List<CartEntry>> {
  CartControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartControllerHash();

  @$internal
  @override
  CartController create() => CartController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<CartEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<CartEntry>>(value),
    );
  }
}

String _$cartControllerHash() => r'42c23d1cab4bd6ecd20e8d11ebfbf6a61a7634f9';

abstract class _$CartController extends $Notifier<List<CartEntry>> {
  List<CartEntry> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<CartEntry>, List<CartEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<CartEntry>, List<CartEntry>>,
              List<CartEntry>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
