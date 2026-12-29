import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/localization/l10n_extension.dart';
import '../../../../../core/widgets/admin/admin_scaffold.dart';
import '../../../../../core/widgets/admin/admin_text_field.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../../estimator/domain/estimator_types.dart';
import '../../../../estimator/presentation/estimator_labels.dart';
import '../../application/estimator_pricing_controller.dart';

class AdminEstimatorPricingPage extends ConsumerStatefulWidget {
  const AdminEstimatorPricingPage({super.key});
  @override
  ConsumerState<AdminEstimatorPricingPage> createState() => _AdminEstimatorPricingPageState();
}

class _AdminEstimatorPricingPageState extends ConsumerState<AdminEstimatorPricingPage> {
  late final Map<BuildingType, Map<FinishLevel, TextEditingController>> _rates;
  late final Map<EstimatorExtra, TextEditingController> _extras;

  static String _fmt(double v) => v.toStringAsFixed(v.truncateToDouble() == v ? 0 : 2);

  @override
  void initState() {
    super.initState();
    final p = ref.read(estimatorPricingControllerProvider);
    _rates = {for (final t in BuildingType.values) t: {for (final f in FinishLevel.values) f: TextEditingController(text: _fmt(p.rate(t, f)))}};
    _extras = {for (final e in EstimatorExtra.values) e: TextEditingController(text: _fmt(p.extra(e)))};
  }

  @override
  void dispose() {
    for (final c in [..._rates.values.expand((m) => m.values), ..._extras.values]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final c = ref.read(estimatorPricingControllerProvider.notifier);
    double parse(TextEditingController t) => double.tryParse(t.text) ?? 0;
    _rates.forEach((t, m) => m.forEach((f, ctrl) => c.setRate(t, f, parse(ctrl))));
    _extras.forEach((e, ctrl) => c.setExtra(e, parse(ctrl)));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.adminSaved)));
  }

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 12, top: 8),
        child: Text(t, style: AppTextStyles.headlineAr.copyWith(fontSize: 18)),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AdminScaffold(
      title: l.adminPricingTitle,
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: ListView(children: [
            for (final t in BuildingType.values) ...[
              _title('${l.typeTitle(t)} — ${l.adminPricingRateHint}'),
              Row(children: [
                for (final f in FinishLevel.values)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(end: 12),
                      child: AdminTextField(label: l.finishTitle(f), controller: _rates[t]![f]!, keyboardType: TextInputType.number),
                    ),
                  ),
              ]),
              const SizedBox(height: 20),
            ],
            _title(l.estSecExtras),
            Wrap(spacing: 12, runSpacing: 12, children: [
              for (final e in EstimatorExtra.values)
                SizedBox(
                  width: 260,
                  child: AdminTextField(label: '${l.extraTitle(e)} (\$${l.unitSuffix(e.unit)})', controller: _extras[e]!, keyboardType: TextInputType.number),
                ),
            ]),
            const SizedBox(height: 28),
          ]),
        ),
        AppButton.primary(label: l.adminPricingSave, onPressed: _save),
      ]),
    );
  }
}
