import 'package:flutter/material.dart';
import '../../../home/presentation/widgets/about_preview_section.dart';
import '../../../home/presentation/widgets/why_us_section.dart';
import '../../../home/presentation/widgets/process_section.dart';
import '../../../home/presentation/widgets/stats_section.dart';
import '../../../home/presentation/widgets/director_quote_section.dart';
import '../widgets/team_section.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/whatsapp_floating_button.dart';
import '../../../../core/widgets/reveal_on_scroll.dart';
import '../../../../core/localization/l10n_extension.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppScaffold(
      body: Stack(children: [
        SingleChildScrollView(
          child: Column(children: [
            PageHeader(title: l.aboutPageTitle, subtitle: l.aboutPageSubtitle),
            const RevealOnScroll(index: 1, child: AboutPreviewSection()),
            const RevealOnScroll(index: 2, child: StatsSection()),
            const RevealOnScroll(index: 3, child: WhyUsSection()),
            const RevealOnScroll(index: 4, child: TeamSection()),
            const RevealOnScroll(index: 5, child: ProcessSection()),
            const RevealOnScroll(index: 6, child: DirectorQuoteSection()),
            const AppFooter(),
          ]),
        ),
        const WhatsAppFloatingButton(),
      ]),
    );
  }
}