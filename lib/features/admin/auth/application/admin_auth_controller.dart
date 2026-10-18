import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AdminAuthController extends _$AdminAuthController {
  @override
  bool build() => false;

  // TODO: استبدال بـ Firebase Auth حقيقي لاحقاً
  static const _username = 'admin';
  static const _password = 'admin123';

  bool login(String username, String password) {
    final ok = username == _username && password == _password;
    if (ok) state = true;
    return ok;
  }

  void logout() => state = false;
}