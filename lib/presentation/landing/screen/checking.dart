import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_resources_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class CheckingPage extends StatelessWidget {
  const CheckingPage({super.key});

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
          const CheckingHeroSection(),
          const SizedBox(height: 40),
          const CheckingProductsSection(),
          const SizedBox(height: 40),
          const CheckingInsightsSection(),
          const SizedBox(height: 40),
          const CheckingResourcesSection(),
          const SizedBox(height: 40),
          const CheckingCTASection(),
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
