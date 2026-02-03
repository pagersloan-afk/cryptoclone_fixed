import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_resources_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class CorporateBankingPage extends StatelessWidget {
  const CorporateBankingPage({super.key});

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
          const CorporateBankingHeroSection(),
          const SizedBox(height: 40),
          const CorporateBankingProductsSection(),
          const SizedBox(height: 40),
          const CorporateBankingInsightsSection(),
          const SizedBox(height: 40),
          const CorporateBankingResourcesSection(),
          const SizedBox(height: 40),
          const CorporateBankingCTASection(),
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
