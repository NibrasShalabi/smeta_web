import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/admin/admin_scaffold.dart';
import '../../../../../core/widgets/admin/admin_text_field.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../estimator/domain/estimator_types.dart';
import '../../application/estimator_pricing_controller.dart';


class AdminEstimatorPricingPage extends ConsumerStatefulWidget {
  const AdminEstimatorPricingPage({super.key});
  @override
  ConsumerState<AdminEstimatorPricingPage> createState() => _AdminEstimatorPricingPageState();
}

class _AdminEstimatorPricingPageState extends ConsumerState<AdminEstimatorPricingPage> {
  late final Map<BuildingType, Map<FinishLevel, TextEditingController>> _controllers;
  static const _typeLabels = {BuildingType.villa: 'فيلا', BuildingType.building: 'عمارة', BuildingType.tower: 'برج'};
  static const _levelLabels = {FinishLevel.economic: 'اقتصادي', FinishLevel.standard: 'متوسط', FinishLevel.luxury: 'فاخر'};

  @override
  void initState() {
    super.initState();
    final table = ref.read(estimatorPricingControllerProvider);
    _controllers = {for (final t in BuildingType.values) t: {for (final f in FinishLevel.values) f: TextEditingController(text: table[t]![f].toString())}};
  }

  void _save() {
    final controller = ref.read(estimatorPricingControllerProvider.notifier);
    for (final t in BuildingType.values) {
      for (final f in FinishLevel.values) {
        controller.setPrice(t, f, double.tryParse(_controllers[t]![f]!.text) ?? 0);
      }
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم الحفظ')));
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      title: 'تسعير الحاسبة (سعر المتر)',
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: ListView(children: [
          for (final t in BuildingType.values) ...[
            Text(_typeLabels[t]!, style: AppTextStyles.headlineAr.copyWith(fontSize: 18)),
            const SizedBox(height: 12),
            Row(children: [for (final f in FinishLevel.values) Expanded(child: Padding(padding: const EdgeInsets.only(left: 12), child: AdminTextField(label: _levelLabels[f]!, controller: _controllers[t]![f]!, keyboardType: TextInputType.number)))]),
            const SizedBox(height: 28),
          ],
        ])),
        AppButton.primary(label: 'حفظ التسعير', onPressed: _save),
      ]),
    );
  }
}