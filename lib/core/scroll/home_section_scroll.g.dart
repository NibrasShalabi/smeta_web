// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_section_scroll.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScrollToHomeSection)
final scrollToHomeSectionProvider = ScrollToHomeSectionProvider._();

final class ScrollToHomeSectionProvider
    extends $NotifierProvider<ScrollToHomeSection, HomeSection?> {
  ScrollToHomeSectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scrollToHomeSectionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scrollToHomeSectionHash();

  @$internal
  @override
  ScrollToHomeSection create() => ScrollToHomeSection();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeSection? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeSection?>(value),
    );
  }
}

String _$scrollToHomeSectionHash() =>
    r'e24b4f90201ca60573ae0cee57a0052be5e7f86d';

abstract class _$ScrollToHomeSection extends $Notifier<HomeSection?> {
  HomeSection? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HomeSection?, HomeSection?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeSection?, HomeSection?>,
              HomeSection?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
