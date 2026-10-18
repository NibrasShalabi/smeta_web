// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_messages_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ContactMessagesController)
final contactMessagesControllerProvider = ContactMessagesControllerProvider._();

final class ContactMessagesControllerProvider
    extends $NotifierProvider<ContactMessagesController, List<ContactMessage>> {
  ContactMessagesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contactMessagesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contactMessagesControllerHash();

  @$internal
  @override
  ContactMessagesController create() => ContactMessagesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ContactMessage> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ContactMessage>>(value),
    );
  }
}

String _$contactMessagesControllerHash() =>
    r'72da5684294ad6609c82711a28a9bcc036b608fe';

abstract class _$ContactMessagesController
    extends $Notifier<List<ContactMessage>> {
  List<ContactMessage> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<ContactMessage>, List<ContactMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<ContactMessage>, List<ContactMessage>>,
              List<ContactMessage>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
