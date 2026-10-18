// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estimator_pricing_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EstimatorPricingController)
final estimatorPricingControllerProvider =
    EstimatorPricingControllerProvider._();

final class EstimatorPricingControllerProvider
    extends $NotifierProvider<EstimatorPricingController, PricingTable> {
  EstimatorPricingControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'estimatorPricingControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$estimatorPricingControllerHash();

  @$internal
  @override
  EstimatorPricingController create() => EstimatorPricingController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PricingTable value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PricingTable>(value),
    );
  }
}

String _$estimatorPricingControllerHash() =>
    r'e062379a6dd081b93e791bc2a4dcb0dca5a19502';

abstract class _$EstimatorPricingController extends $Notifier<PricingTable> {
  PricingTable build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PricingTable, PricingTable>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PricingTable, PricingTable>,
              PricingTable,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
