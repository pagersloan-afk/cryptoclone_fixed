import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/commercial/section_1.dart';
import 'package:ecommerce_app/presentation/landing/sections/commercial/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/disclosure.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class CommercialPage extends StatelessWidget {
  const CommercialPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const CommercialHeroBanner(),
          const SizedBox(height: 40),
          const CommercialInsightsSection(),
          const SizedBox(height: 40),
          const CompareButtonSection(),
          const SizedBox(height: 40),
          const StrategyInsightsSection(),
          const SizedBox(height: 40),
          const BenefitsResourcesSection(),
          const SizedBox(height: 40),
          const CommercialContactCTA(),
          const SizedBox(height: 30),
          const DisclosureSection(),
          const SizedBox(height: 40),

          // ⭐ Use the prefixed footer to avoid name collision
          const about.PremiumFooter(),
        ],
      ),
    );

    // ⭐ MOBILE → AppScaffold WITHOUT AppBar (drawer only)
    if (isMobile) {
      return AppScaffold(body: content);
    }

    // ⭐ DESKTOP → original layout
    return Scaffold(backgroundColor: Colors.white, body: content);
  }
}
