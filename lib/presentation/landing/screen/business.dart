import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/business/business_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_resources_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class BusinessPage extends StatelessWidget {
  const BusinessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only
          if (!isMobile) const MainSubNavigation(),

          const SizedBox(height: 40),
          const BusinessHeroSection(),
          const SizedBox(height: 40),
          const BusinessProductsSection(),
          const SizedBox(height: 40),
          const BusinessInsightsSection(),
          const SizedBox(height: 40),
          const BusinessResourcesSection(),
          const SizedBox(height: 40),
          const BusinessCTASection(),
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
