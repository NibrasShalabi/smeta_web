import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/scroll/home_section_scroll.dart';
import '../widgets/hero_section.dart';
import '../widgets/location_section.dart';
import '../widgets/trust_strip_section.dart';
import '../widgets/stats_section.dart';
import '../widgets/about_preview_section.dart';
import '../widgets/why_us_section.dart';
import '../widgets/process_section.dart';
import '../widgets/services_section.dart';
import '../widgets/projects_preview_section.dart';
import '../widgets/director_quote_section.dart';
import '../widgets/cta_estimator_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/map_section.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_footer.dart';
import '../../../../core/widgets/whatsapp_floating_button.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});
  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    ref.listen(scrollToHomeSectionProvider, (prev, next) {
      if (next != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final ctx = homeSectionKeys[next]?.currentContext;
          if (ctx != null) Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 500));
          ref.read(scrollToHomeSectionProvider.notifier).clear();
        });
      }
    });

    return AppScaffold(
      body: Stack(children: [
        SingleChildScrollView(
          child: Column(children: [
            const HeroSection(),
            const TrustStripSection(),
            const StatsSection(),
            KeyedSubtree(key: homeSectionKeys[HomeSection.about], child: const AboutPreviewSection()),
            const WhyUsSection(),
            const ProcessSection(),
            const ServicesSection(),
            const ProjectsPreviewSection(),
            const DirectorQuoteSection(),
            KeyedSubtree(key: homeSectionKeys[HomeSection.estimator], child: const CtaEstimatorSection()),
            KeyedSubtree(key: homeSectionKeys[HomeSection.contact], child: const ContactSection()),
            KeyedSubtree(key: homeSectionKeys[HomeSection.location], child: const LocationSection()),
            const AppFooter(),
          ]),
        ),
        const WhatsAppFloatingButton(),
      ]),
    );
  }
}