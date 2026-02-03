import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

import 'package:ecommerce_app/presentation/landing/sections/savings/savings_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_resources_section.dart';

import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

import 'package:flutter/material.dart';

class SavingsPage extends StatelessWidget {
  const SavingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const SizedBox(height: 40),

          const SavingsHeroSection(),
          const SizedBox(height: 40),

          const SavingsProductsSection(),
          const SizedBox(height: 40),

          const SavingsInsightsSection(),
          const SizedBox(height: 40),

          const SavingsResourcesSection(),
          const SizedBox(height: 40),

          const SavingsCTASection(),
          const SizedBox(height: 40),

          // ⭐ Use prefixed footer to avoid name collision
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
