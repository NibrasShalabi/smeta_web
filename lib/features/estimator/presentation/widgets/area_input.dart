// features/estimator/presentation/widgets/area_input.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../application/estimator_controller.dart';

/// سلايدر + حقل رقمي متزامنين لمساحة الطابق.
class AreaInput extends ConsumerStatefulWidget {
  const AreaInput({super.key});

  @override
  ConsumerState<AreaInput> createState() => _AreaInputState();
}

class _AreaInputState extends ConsumerState<AreaInput> {
  late final _field = TextEditingController(text: ref.read(estimatorControllerProvider).area.round().toString());
  final _focus = FocusNode();

  @override
  void dispose() {
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _commitField() {
    final v = double.tryParse(_field.text);
    if (v != null) ref.read(estimatorControllerProvider.notifier).setArea(v);
    _field.text = ref.read(estimatorControllerProvider).area.round().toString();
  }

  @override
  Widget build(BuildContext context) {
    final area = ref.watch(estimatorControllerProvider.select((s) => s.area));
    ref.listen(estimatorControllerProvider.select((s) => s.area), (_, a) {
      if (!_focus.hasFocus) _field.text = a.round().toString();
    });

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 16, 10),
      decoration: BoxDecoration(color: AppColors.navySurface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.gold,
              inactiveTrackColor: AppColors.border,
              thumbColor: AppColors.goldLight,
              overlayColor: AppColors.gold.withValues(alpha: .15),
              trackHeight: 3,
            ),
            child: Slider(
              value: area,
              min: EstimatorController.minArea,
              max: EstimatorController.maxArea,
              onChanged: (v) => ref.read(estimatorControllerProvider.notifier).setArea((v / 5).roundToDouble() * 5),
            ),
          ),
        ),
        SizedBox(
          width: 110,
          child: TextField(
            controller: _field,
            focusNode: _focus,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
            onSubmitted: (_) => _commitField(),
            onTapOutside: (_) {
              _commitField();
              _focus.unfocus();
            },
            style: AppTextStyles.headlineAr.copyWith(fontSize: 20, color: AppColors.gold),
            decoration: InputDecoration(
              suffixText: context.l10n.estAreaUnit,
              suffixStyle: AppTextStyles.bodyAr.copyWith(fontSize: 13),
              isDense: true,
              filled: true,
              fillColor: AppColors.navy,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.border)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gold)),
            ),
          ),
        ),
      ]),
    );
  }
}
