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
    extends $NotifierProvider<EstimatorPricingController, EstimatorPricing> {
  EstimatorPricingControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'estimatorPricingControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$estimatorPricingControllerHash();

  @$internal
  @override
  EstimatorPricingController create() => EstimatorPricingController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstimatorPricing value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstimatorPricing>(value),
    );
  }
}

String _$estimatorPricingControllerHash() =>
    r'af7f8a691e1c37f74ed0c836d5c0066b8e76622c';

abstract class _$EstimatorPricingController
    extends $Notifier<EstimatorPricing> {
  EstimatorPricing build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EstimatorPricing, EstimatorPricing>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EstimatorPricing, EstimatorPricing>,
              EstimatorPricing,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
