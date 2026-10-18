import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/contact_message.dart';

part 'contact_messages_controller.g.dart';

@riverpod
class ContactMessagesController extends _$ContactMessagesController {
  @override
  List<ContactMessage> build() => [];

  void add(ContactMessage m) => state = [m, ...state];
  void remove(String id) => state = state.where((m) => m.id != id).toList();
}