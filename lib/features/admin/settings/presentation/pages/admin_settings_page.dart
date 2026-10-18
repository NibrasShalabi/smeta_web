import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/application/company_settings_controller.dart';
import '../../../../../core/data/company_settings.dart';
import '../../../../../core/widgets/admin/admin_scaffold.dart';
import '../../../../../core/widgets/admin/admin_text_field.dart';
import '../../../../../core/widgets/app_button.dart';


class AdminSettingsPage extends ConsumerStatefulWidget {
  const AdminSettingsPage({super.key});
  @override
  ConsumerState<AdminSettingsPage> createState() => _AdminSettingsPageState();
}

class _AdminSettingsPageState extends ConsumerState<AdminSettingsPage> {
  late final TextEditingController _projects, _years, _engineers, _satisfaction, _phone, _whatsapp, _email, _address, _hours;

  @override
  void initState() {
    super.initState();
    final s = ref.read(companySettingsControllerProvider);
    _projects = TextEditingController(text: s.projectsCount.toString());
    _years = TextEditingController(text: s.yearsExperience.toString());
    _engineers = TextEditingController(text: s.engineersCount.toString());
    _satisfaction = TextEditingController(text: s.satisfactionPercent.toString());
    _phone = TextEditingController(text: s.phone);
    _whatsapp = TextEditingController(text: s.whatsappNumber);
    _email = TextEditingController(text: s.email);
    _address = TextEditingController(text: s.address);
    _hours = TextEditingController(text: s.workingHours);
  }

  void _save() {
    ref.read(companySettingsControllerProvider.notifier).update(CompanySettings(
      projectsCount: int.tryParse(_projects.text) ?? 0,
      yearsExperience: int.tryParse(_years.text) ?? 0,
      engineersCount: int.tryParse(_engineers.text) ?? 0,
      satisfactionPercent: int.tryParse(_satisfaction.text) ?? 0,
      phone: _phone.text.trim(), whatsappNumber: _whatsapp.text.trim(),
      email: _email.text.trim(), address: _address.text.trim(), workingHours: _hours.text.trim(),
    ));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم الحفظ')));
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      title: 'إعدادات الشركة',
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: ListView(children: [
          Row(children: [
            Expanded(child: AdminTextField(label: 'عدد المشاريع المنفذة', controller: _projects, keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: AdminTextField(label: 'سنوات الخبرة', controller: _years, keyboardType: TextInputType.number)),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: AdminTextField(label: 'عدد المهندسين', controller: _engineers, keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: AdminTextField(label: 'نسبة رضا العملاء', controller: _satisfaction, keyboardType: TextInputType.number)),
          ]),
          const SizedBox(height: 24),
          AdminTextField(label: 'رقم الهاتف', controller: _phone),
          const SizedBox(height: 16),
          AdminTextField(label: 'رقم واتساب (بدون +)', controller: _whatsapp),
          const SizedBox(height: 16),
          AdminTextField(label: 'البريد الإلكتروني', controller: _email),
          const SizedBox(height: 16),
          AdminTextField(label: 'العنوان', controller: _address),
          const SizedBox(height: 16),
          AdminTextField(label: 'أوقات العمل', controller: _hours),
        ])),
        const SizedBox(height: 20),
        AppButton.primary(label: 'حفظ الإعدادات', onPressed: _save),
      ]),
    );
  }
}