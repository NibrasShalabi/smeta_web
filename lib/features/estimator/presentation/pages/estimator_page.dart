import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../../../../core/scroll/home_section_scroll.dart';
import '../../application/estimator_controller.dart';
import '../../domain/estimator_types.dart';
import '../widgets/step_progress.dart';
import '../widgets/selectable_card.dart';
import '../widgets/floor_visualizer.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';

class EstimatorPage extends ConsumerWidget {
  const EstimatorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final state = ref.watch(estimatorControllerProvider);
    final controller = ref.read(estimatorControllerProvider.notifier);

    final steps = [
      _typeStep(l, state, controller),
      _floorsStep(l, state, controller),
      _areaStep(l, state, controller),
      _finishStep(l, state, controller),
      _resultStep(context, ref, l, controller),
    ];

    return AppScaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 70),
            child: Column(children: [
              Text(l.estimatorTitle, style: AppTextStyles.headlineAr.copyWith(fontSize: 28)),
              const SizedBox(height: 30),
              StepProgress(current: state.step, total: steps.length),
              const SizedBox(height: 44),
              steps[state.step],
              const SizedBox(height: 36),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                if (state.step > 0)
                  AppButton.secondary(label: l.estBack, onPressed: controller.back)
                else
                  const SizedBox(),
                if (state.step < steps.length - 1)
                  AppButton.primary(label: l.estNext, onPressed: controller.next),
              ]),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _typeStep(dynamic l, EstimatorState s, EstimatorController c) => Column(children: [
    Text(l.estStepType, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textSecondary)),
    const SizedBox(height: 20),
    Row(children: [
      Expanded(child: SelectableCard(label: l.estVilla, selected: s.buildingType == BuildingType.villa, onTap: () => c.setType(BuildingType.villa))),
      const SizedBox(width: 12),
      Expanded(child: SelectableCard(label: l.estBuilding, selected: s.buildingType == BuildingType.building, onTap: () => c.setType(BuildingType.building))),
      const SizedBox(width: 12),
      Expanded(child: SelectableCard(label: l.estTower, selected: s.buildingType == BuildingType.tower, onTap: () => c.setType(BuildingType.tower))),
    ]),
  ]);

  Widget _floorsStep(dynamic l, EstimatorState s, EstimatorController c) => Column(children: [
    Text('${l.estStepFloors}: ${s.floors}', style: AppTextStyles.bodyAr.copyWith(color: AppColors.textSecondary)),
    FloorVisualizer(floors: s.floors),
    Slider(
      value: s.floors.toDouble(), min: 1, max: 15, divisions: 14,
      activeColor: AppColors.gold, inactiveColor: AppColors.border,
      onChanged: (v) => c.setFloors(v.round()),
    ),
  ]);

  Widget _areaStep(dynamic l, EstimatorState s, EstimatorController c) => Column(children: [
    Text('${l.estStepArea}: ${s.area.round()}', style: AppTextStyles.bodyAr.copyWith(color: AppColors.textSecondary)),
    const SizedBox(height: 20),
    Slider(
      value: s.area, min: 80, max: 800, divisions: 72,
      activeColor: AppColors.gold, inactiveColor: AppColors.border,
      onChanged: c.setArea,
    ),
  ]);

  Widget _finishStep(dynamic l, EstimatorState s, EstimatorController c) => Column(children: [
    Text(l.estStepFinish, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textSecondary)),
    const SizedBox(height: 20),
    Row(children: [
      Expanded(child: SelectableCard(label: l.estEconomic, selected: s.finishLevel == FinishLevel.economic, onTap: () => c.setFinish(FinishLevel.economic))),
      const SizedBox(width: 12),
      Expanded(child: SelectableCard(label: l.estStandard, selected: s.finishLevel == FinishLevel.standard, onTap: () => c.setFinish(FinishLevel.standard))),
      const SizedBox(width: 12),
      Expanded(child: SelectableCard(label: l.estLuxury, selected: s.finishLevel == FinishLevel.luxury, onTap: () => c.setFinish(FinishLevel.luxury))),
    ]),
  ]);

  Widget _resultStep(BuildContext context, WidgetRef ref, dynamic l, EstimatorController c) {
    final (min, max) = c.priceRange;
    final fmt = NumberFormat.decimalPattern('en');

    return Column(children: [
      Text(l.estResultTitle, style: AppTextStyles.headlineAr.copyWith(fontSize: 22)),
      const SizedBox(height: 12),
      Directionality(
        textDirection: TextDirection.ltr,
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(fmt.format(min.round()), style: AppTextStyles.headlineAr.copyWith(fontSize: 30, color: AppColors.gold)),
          const SizedBox(width: 10),
          const Text('-', style: TextStyle(color: AppColors.gold, fontSize: 24)),
          const SizedBox(width: 10),
          Text(fmt.format(max.round()), style: AppTextStyles.headlineAr.copyWith(fontSize: 30, color: AppColors.gold)),
          const SizedBox(width: 10),
          Text(l.estCurrency, style: AppTextStyles.bodyAr.copyWith(fontSize: 16, color: AppColors.gold)),
        ]),
      ),
      const SizedBox(height: 8),
      Text(l.estResultNote, style: AppTextStyles.bodyAr.copyWith(fontSize: 12)),
      const SizedBox(height: 32),
      SizedBox(
        width: double.infinity,
        child: AppButton.primary(
          label: l.estContactCta,
          onPressed: () {
            ref.read(scrollToHomeSectionProvider.notifier).request(HomeSection.contact);
            context.go('/');
          },
        ),
      ),
    ]);
  }
}