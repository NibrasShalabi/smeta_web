// features/estimator/presentation/widgets/estimate_summary.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/application/company_settings_controller.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/blur_switcher.dart';
import '../../../../l10n/app_localizations.dart';
import '../../application/estimator_controller.dart';
import '../../domain/estimate.dart';
import '../estimator_labels.dart';
import 'animated_amount.dart';

/// يفتح واتساب برسالة فيها كل الاختيارات والتقدير.
void requestQuote(WidgetRef ref, AppLocalizations l) {
  final i = ref.read(estimatorControllerProvider);
  final e = ref.read(estimateProvider);
  final lines = [
    l.estWaIntro,
    '• ${l.estSecType}: ${l.typeTitle(i.type)}',
    '• ${l.estFloorsUnit}: ${i.floors}',
    '• ${l.estSecArea}: ${i.area.round()} ${l.estAreaUnit} (${l.estTotalArea}: ${i.totalArea.round()} ${l.estAreaUnit})',
    '• ${l.estSecFinish}: ${l.finishTitle(i.finish)}',
    if (i.extras.isNotEmpty) '• ${l.estSecExtras}: ${i.extras.map(l.extraTitle).join('، ')}',
    '• ${l.estResultTitle}: ${usd.format(e.min)} – ${usd.format(e.max)}',
  ];
  final number = ref.read(companySettingsControllerProvider).whatsappNumber;
  launchUrl(Uri.parse('https://wa.me/$number?text=${Uri.encodeComponent(lines.join('\n'))}'), mode: LaunchMode.externalApplication);
}

class EstimateSummary extends ConsumerWidget {
  const EstimateSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final input = ref.watch(estimatorControllerProvider);
    final e = ref.watch(estimateProvider);
    final priceStyle = AppTextStyles.headlineAr.copyWith(fontSize: 30, color: AppColors.gold, height: 1.2);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.navySurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withValues(alpha: .3)),
        boxShadow: [BoxShadow(color: AppColors.gold.withValues(alpha: .08), blurRadius: 40)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(fit: StackFit.expand, children: [
            BlurSwitcher(
              child: Image.asset(input.type.image, key: ValueKey(input.type), fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                  errorBuilder: (_, _, _) => const ColoredBox(color: AppColors.navySurface2)),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, AppColors.navySurface], stops: [.45, 1]),
              ),
            ),
            PositionedDirectional(
              start: 20,
              bottom: 8,
              child: Text('${l.typeTitle(input.type)} · ${l.finishTitle(input.finish)}', style: AppTextStyles.headlineAr.copyWith(fontSize: 20)),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.estResultTitle, style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
            const SizedBox(height: 6),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Wrap(crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
                AnimatedAmount(value: e.min, style: priceStyle),
                Text('–', style: priceStyle),
                AnimatedAmount(value: e.max, style: priceStyle),
              ]),
            ),
            const SizedBox(height: 20),
            const Divider(color: AppColors.border, height: 1),
            const SizedBox(height: 12),
            _Row(l.estTotalArea, '${e.totalArea.round()} ${l.estAreaUnit}'),
            _Row(l.estRate, '${usd.format(e.rate)} ${l.estPerSqm}'),
            _Row(l.estBaseCost, usd.format(e.baseCost)),
            if (e.extrasCost.isNotEmpty) _Row(l.estExtrasCost, usd.format(e.extrasTotal)),
            const SizedBox(height: 20),
            AppButton.primary(label: l.estWhatsappCta, onPressed: () => requestQuote(ref, l)),
            const SizedBox(height: 12),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.info_outline_rounded, size: 14, color: AppColors.grey),
              const SizedBox(width: 6),
              Expanded(child: Text(l.estResultNote, style: AppTextStyles.bodyAr.copyWith(fontSize: 11.5, height: 1.5))),
            ]),
          ]),
        ),
      ]),
    );
  }
}

class _Row extends StatelessWidget {
  final String label, value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Expanded(child: Text(label, style: AppTextStyles.bodyAr.copyWith(fontSize: 13.5))),
          Text(value, textDirection: TextDirection.ltr, style: AppTextStyles.bodyAr.copyWith(fontSize: 14, color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        ]),
      );
}

/// شريط سفلي للموبايل: السعر + زر عرض السعر.
class EstimateBottomBar extends ConsumerWidget {
  const EstimateBottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final e = ref.watch(estimateProvider);
    final style = AppTextStyles.headlineAr.copyWith(fontSize: 18, color: AppColors.gold);
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: const BoxDecoration(color: AppColors.navySurface, border: Border(top: BorderSide(color: AppColors.gold, width: .6))),
      child: SafeArea(
        top: false,
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(l.estResultTitle, style: AppTextStyles.bodyAr.copyWith(fontSize: 11.5)),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    AnimatedAmount(value: e.min, style: style),
                    Text(' – ', style: style),
                    AnimatedAmount(value: e.max, style: style),
                  ]),
                ),
              ),
            ]),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.gold, foregroundColor: AppColors.navy, shape: const RoundedRectangleBorder()),
            onPressed: () => requestQuote(ref, l),
            child: Text(l.estQuoteShort),
          ),
        ]),
      ),
    );
  }
}
