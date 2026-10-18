import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/company_settings.dart';

part 'company_settings_controller.g.dart';

@riverpod
class CompanySettingsController extends _$CompanySettingsController {
  @override
  CompanySettings build() => const CompanySettings();

  void update(CompanySettings settings) => state = settings;
}