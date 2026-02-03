import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

import 'package:ecommerce_app/presentation/landing/sections/premier/premier_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_relationship_section.dart';

import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class PremierPage extends StatelessWidget {
  const PremierPage({super.key});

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

          const PremierHeroSection(),
          const SizedBox(height: 40),

          const PremierProductsSection(),
          const SizedBox(height: 40),

          const PremierInsightsSection(),
          const SizedBox(height: 40),

          const PremierRelationshipSection(),
          const SizedBox(height: 40),

          const PremierCTASection(),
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
