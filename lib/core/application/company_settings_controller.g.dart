// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_settings_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CompanySettingsController)
final companySettingsControllerProvider = CompanySettingsControllerProvider._();

final class CompanySettingsControllerProvider
    extends $NotifierProvider<CompanySettingsController, CompanySettings> {
  CompanySettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'companySettingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$companySettingsControllerHash();

  @$internal
  @override
  CompanySettingsController create() => CompanySettingsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CompanySettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CompanySettings>(value),
    );
  }
}

String _$companySettingsControllerHash() =>
    r'bf20219d6b29c8a19fe7cb5e292c44fe3dbe9e0b';

abstract class _$CompanySettingsController extends $Notifier<CompanySettings> {
  CompanySettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CompanySettings, CompanySettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CompanySettings, CompanySettings>,
              CompanySettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
