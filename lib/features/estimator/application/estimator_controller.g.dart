// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estimator_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EstimatorController)
final estimatorControllerProvider = EstimatorControllerProvider._();

final class EstimatorControllerProvider
    extends $NotifierProvider<EstimatorController, EstimateInput> {
  EstimatorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'estimatorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$estimatorControllerHash();

  @$internal
  @override
  EstimatorController create() => EstimatorController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstimateInput value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstimateInput>(value),
    );
  }
}

String _$estimatorControllerHash() =>
    r'f7d7b0cf7800e19702d61bf14c65ef138895821c';

abstract class _$EstimatorController extends $Notifier<EstimateInput> {
  EstimateInput build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EstimateInput, EstimateInput>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EstimateInput, EstimateInput>,
              EstimateInput,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(estimate)
final estimateProvider = EstimateProvider._();

final class EstimateProvider
    extends $FunctionalProvider<Estimate, Estimate, Estimate>
    with $Provider<Estimate> {
  EstimateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'estimateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$estimateHash();

  @$internal
  @override
  $ProviderElement<Estimate> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Estimate create(Ref ref) {
    return estimate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Estimate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Estimate>(value),
    );
  }
}

String _$estimateHash() => r'6a7a12fa4ee9ab823a183902c105f40a646f25e7';
