// features/about/presentation/widgets/team_section.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_breakpoints.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/network_image_placeholder.dart';

class TeamSection extends StatelessWidget {
  const TeamSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final members = [
      (l.member1Name, l.member1Role), (l.member2Name, l.member2Role), (l.member3Name, l.member3Role),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(children: [
        SectionHeader(title: l.teamTitle, subtitle: l.teamSubtitle),
        const SizedBox(height: 44),
        LayoutBuilder(builder: (_, c) {
          final isMobile = AppBreakpoints.isMobile(c.maxWidth);
          final cards = [
            for (final m in members)
              SizedBox(
                width: isMobile ? c.maxWidth : c.maxWidth / 3 - 16,
                child: Column(children: [
                  AspectRatio(aspectRatio: 1, child: NetworkImagePlaceholder(label: l.memberPhoto)),
                  const SizedBox(height: 16),
                  Text(m.$1, style: AppTextStyles.bodyAr.copyWith(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(m.$2, style: AppTextStyles.bodyAr.copyWith(fontSize: 13)),
                ]),
              ),
          ];
          return isMobile
              ? Column(children: [for (final c in cards) Padding(padding: const EdgeInsets.only(bottom: 32), child: c)])
              : Row(crossAxisAlignment: CrossAxisAlignment.start, children: cards);
        }),
      ]),
    );
  }
}