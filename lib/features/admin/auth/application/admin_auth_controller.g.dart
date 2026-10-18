// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminAuthController)
final adminAuthControllerProvider = AdminAuthControllerProvider._();

final class AdminAuthControllerProvider
    extends $NotifierProvider<AdminAuthController, bool> {
  AdminAuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminAuthControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminAuthControllerHash();

  @$internal
  @override
  AdminAuthController create() => AdminAuthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$adminAuthControllerHash() =>
    r'd5fa9a1f686fc25e7b6b0c1a0de3818848c7f5aa';

abstract class _$AdminAuthController extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
