import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../widgets/area_input.dart';
import '../widgets/estimate_summary.dart';
import '../widgets/estimator_section.dart';
import '../widgets/extras_selector.dart';
import '../widgets/finish_selector.dart';
import '../widgets/floors_stepper.dart';
import '../widgets/type_selector.dart';

/// حاسبة التكلفة: مدخلات بصفحة وحدة + ملخص مباشر.
/// ديسكتوب: المدخلات بتنزلق والملخص ثابت جنبها. موبايل/تابلت: المدخلات + شريط سعر ثابت تحت.
class EstimatorPage extends StatelessWidget {
  const EstimatorPage({super.key});

  static const _maxWidth = 1280.0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final header = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 56, height: 3, color: AppColors.gold),
      const SizedBox(height: 18),
      Text(l.estimatorTitle, style: AppTextStyles.headlineAr.copyWith(fontSize: 34)),
      const SizedBox(height: 10),
      Text(l.estimatorSubtitle, style: AppTextStyles.bodyAr.copyWith(fontSize: 15)),
      const SizedBox(height: 48),
    ]);
    final inputs = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      header,
      EstimatorSection(number: 1, title: l.estSecType, child: const TypeSelector()),
      EstimatorSection(number: 2, title: l.estSecFloors, child: const FloorsStepper()),
      EstimatorSection(number: 3, title: l.estSecArea, hint: l.estAreaHint, child: const AreaInput()),
      EstimatorSection(number: 4, title: l.estSecFinish, child: const FinishSelector()),
      EstimatorSection(number: 5, title: l.estSecExtras, hint: l.estExtrasHint, child: const ExtrasSelector()),
    ]);

    return AppScaffold(
      body: LayoutBuilder(builder: (_, c) {
        if (!AppBreakpoints.isDesktop(c.maxWidth)) {
          return Column(children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [
                  Padding(padding: const EdgeInsets.fromLTRB(20, 40, 20, 8), child: inputs),
                  const AppFooter(),
                ]),
              ),
            ),
            const EstimateBottomBar(),
          ]);
        }
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxWidth),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(32, 56, 32, 40),
                  child: inputs,
                ),
              ),
              SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  padding: const EdgeInsetsDirectional.fromSTEB(0, 56, 32, 32),
                  child: const EstimateSummary(),
                ),
              ),
            ]),
          ),
        );
      }),
    );
  }
}
