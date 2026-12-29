// features/home/presentation/widgets/services_section.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/blur_switcher.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/services_catalog.dart';
import 'services/service_bar.dart';
import 'services/service_visual.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  static const _desktopHeight = 640.0;
  int _index = 0, _sub = 0;
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    for (final p in {for (final s in ServicesCatalog.of(context.l10n)) ...s.subItems.map((e) => e.image)}) {
      precacheImage(AssetImage(p), context, onError: (_, _) {});
    }
  }

  void _goTo(int i, int total) => setState(() {
        _index = (i + total) % total;
        _sub = 0;
      });

  void _selectSub(int serviceIndex, int sub) {
    if (serviceIndex == _index && sub != _sub) setState(() => _sub = sub);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final services = ServicesCatalog.of(l);
    final serviceIndex = _index;
    final service = services[serviceIndex];
    final sub = service.subItems[_sub.clamp(0, service.subItems.length - 1)];
    final visual = ServiceVisual(image: sub.image, label: sub.title);

    final arrows = Row(mainAxisSize: MainAxisSize.min, children: [
      _ArrowButton(icon: Icons.arrow_back_ios_new_rounded, tooltip: l.servicesPrev, onTap: () => _goTo(_index - 1, services.length)),
      const SizedBox(width: 8),
      _ArrowButton(icon: Icons.arrow_forward_ios_rounded, tooltip: l.servicesNext, onTap: () => _goTo(_index + 1, services.length)),
    ]);

    Widget bar({required bool compact}) => BlurSwitcher(
          child: ServiceBar(
            key: ValueKey(serviceIndex),
            service: service,
            index: serviceIndex,
            total: services.length,
            activeSub: _sub,
            compact: compact,
            arrows: arrows,
            onSubSelected: (i) => _selectSub(serviceIndex, i),
          ),
        );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(children: [
        SectionHeader(title: l.servicesTitle, subtitle: l.servicesSubtitle),
        const SizedBox(height: 44),
        LayoutBuilder(builder: (_, c) {
          if (!AppBreakpoints.isDesktop(c.maxWidth)) {
            return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              AspectRatio(aspectRatio: 16 / 10, child: visual),
              const SizedBox(height: 16),
              bar(compact: true),
            ]);
          }
          return SizedBox(
            height: _desktopHeight,
            child: Stack(children: [
              Positioned.fill(child: visual),
              Positioned(left: 24, right: 24, bottom: 24, child: bar(compact: false)),
            ]),
          );
        }),
      ]),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  const _ArrowButton({required this.icon, required this.tooltip, required this.onTap});

  @override
  Widget build(BuildContext context) => Tooltip(
        message: tooltip,
        child: Material(
          color: AppColors.navy.withValues(alpha: .5),
          shape: CircleBorder(side: BorderSide(color: AppColors.gold.withValues(alpha: .6))),
          child: InkWell(
            customBorder: const CircleBorder(),
            hoverColor: AppColors.gold.withValues(alpha: .18),
            onTap: onTap,
            child: Padding(padding: const EdgeInsets.all(12), child: Icon(icon, size: 15, color: AppColors.gold)),
          ),
        ),
      );
}
