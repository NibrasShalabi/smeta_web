// features/estimator/presentation/widgets/floors_stepper.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../application/estimator_controller.dart';

class FloorsStepper extends ConsumerWidget {
  const FloorsStepper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = ref.watch(estimatorControllerProvider);
    final c = ref.read(estimatorControllerProvider.notifier);
    final t = input.type;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: AppColors.navySurface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Row(children: [
        _StepButton(icon: Icons.remove_rounded, enabled: input.floors > t.minFloors, onTap: () => c.setFloors(input.floors - 1)),
        Expanded(
          child: Column(children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (w, a) => ScaleTransition(scale: a, child: FadeTransition(opacity: a, child: w)),
              child: Text('${input.floors}', key: ValueKey(input.floors), style: AppTextStyles.headlineAr.copyWith(fontSize: 40, height: 1.1, color: AppColors.gold)),
            ),
            Text(context.l10n.estFloorsUnit, style: AppTextStyles.bodyAr.copyWith(fontSize: 12.5)),
          ]),
        ),
        _StepButton(icon: Icons.add_rounded, enabled: input.floors < t.maxFloors, onTap: () => c.setFloors(input.floors + 1)),
      ]),
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  const _StepButton({required this.icon, required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.transparent,
        shape: CircleBorder(side: BorderSide(color: enabled ? AppColors.gold : AppColors.border)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? onTap : null,
          child: Padding(padding: const EdgeInsets.all(14), child: Icon(icon, color: enabled ? AppColors.gold : AppColors.border)),
        ),
      );
}
