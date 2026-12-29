import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/application/company_settings_controller.dart';
import '../../../contact/application/contact_messages_controller.dart';
import '../../../contact/domain/contact_message.dart';
import '../../data/services_catalog.dart';

class ContactSection extends ConsumerStatefulWidget {
  const ContactSection({super.key});
  @override
  ConsumerState<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends ConsumerState<ContactSection> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  String? _service;

  InputDecoration _dec(String hint) => InputDecoration(
    hintText: hint, filled: true, fillColor: AppColors.navySurface,
    border: const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide(color: AppColors.border)),
  );

  Widget _infoRow(String label, String value) => Container(
    padding: const EdgeInsets.symmetric(vertical: 18),
    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
      Text(value, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontSize: 15)),
    ]),
  );

  void _submit() {
    if (_name.text.trim().isEmpty || _phone.text.trim().isEmpty) return;
    ref.read(contactMessagesControllerProvider.notifier).add(ContactMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _name.text.trim(), phone: _phone.text.trim(),
      service: _service ?? '', message: _message.text.trim(), createdAt: DateTime.now(),
    ));
    _name.clear(); _phone.clear(); _message.clear();
    setState(() => _service = null);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.contactSentConfirmation)));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final settings = ref.watch(companySettingsControllerProvider);

    final form = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: TextField(controller: _name, style: AppTextStyles.bodyAr, decoration: _dec(l.contactFormName))),
        const SizedBox(width: 16),
        Expanded(child: TextField(controller: _phone, style: AppTextStyles.bodyAr, decoration: _dec(l.contactFormPhone))),
      ]),
      const SizedBox(height: 16),
      DropdownButtonFormField<String>(
        initialValue: _service, decoration: _dec(l.contactFormServiceHint),
        items: ServicesCatalog.of(l).map((e) => e.title).map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
        onChanged: (v) => setState(() => _service = v),
      ),
      const SizedBox(height: 16),
      TextField(controller: _message, maxLines: 5, style: AppTextStyles.bodyAr, decoration: _dec(l.contactFormMessageHint)),
      const SizedBox(height: 20),
      AppButton.primary(label: l.contactFormSubmit, onPressed: _submit),
      const SizedBox(height: 12),
      AppButton.primary(
        label: l.contactDirect,
        onPressed: () => launchUrl(Uri.parse('https://wa.me/${settings.whatsappNumber}'), mode: LaunchMode.externalApplication),
      ),
    ]);

    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 22, height: 1, color: AppColors.gold),
        const SizedBox(width: 10),
        Text(l.contactTitle, style: AppTextStyles.bodyAr.copyWith(color: AppColors.gold, fontSize: 13)),
      ]),
      const SizedBox(height: 18),
      Text(l.contactHeadline, style: AppTextStyles.headlineAr.copyWith(fontSize: 30)),
      const SizedBox(height: 16),
      Text(l.contactSubtitle, style: AppTextStyles.bodyAr.copyWith(fontSize: 15)),
      const SizedBox(height: 36),
      _infoRow(l.contactAddressLabel, settings.address),
      _infoRow(l.contactPhoneLabel, settings.phone),
      _infoRow(l.contactEmailLabel, settings.email),
      _infoRow(l.contactHoursLabel, settings.workingHours),
    ]);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 90),
      child: LayoutBuilder(builder: (_, c) {
        final isMobile = AppBreakpoints.isMobile(c.maxWidth);
        return isMobile
            ? Column(children: [form, const SizedBox(height: 50), info])
            : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: form), const SizedBox(width: 70), Expanded(child: info)]);
      }),
    );
  }
}