import 'package:flutter/material.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n_extension.dart';
import 'map_section.dart';

class LocationSection extends StatelessWidget {
  const LocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 70),
      child: Column(children: [
        SectionHeader(title: l.locationSectionTitle, subtitle: l.locationSectionSubtitle),
        const SizedBox(height: 16),
        Text(l.locationWelcome, textAlign: TextAlign.center, style: AppTextStyles.bodyAr.copyWith(fontSize: 14)),
        const SizedBox(height: 32),
        const MapSection(),
      ]),
    );
  }
}