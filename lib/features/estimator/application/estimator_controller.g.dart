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
    extends $NotifierProvider<EstimatorController, EstimatorState> {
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
  Override overrideWithValue(EstimatorState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstimatorState>(value),
    );
  }
}

String _$estimatorControllerHash() =>
    r'11d4c0bba1435f2fdb7cb402c30f43c8fc5272f5';

abstract class _$EstimatorController extends $Notifier<EstimatorState> {
  EstimatorState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EstimatorState, EstimatorState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EstimatorState, EstimatorState>,
              EstimatorState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
