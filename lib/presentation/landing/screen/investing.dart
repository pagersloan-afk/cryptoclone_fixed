import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/investing/investing_features.dart';
import 'package:ecommerce_app/presentation/landing/sections/investing/investing_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/investing/investing_resources_section.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

// Investing sections
import 'package:ecommerce_app/presentation/landing/sections/investing/investing_hero.dart';
import 'package:ecommerce_app/presentation/landing/sections/investing/investing_products.dart';
import 'package:ecommerce_app/presentation/landing/sections/investing/investing_cta.dart';

class InvestingWealthPage extends StatelessWidget {
  const InvestingWealthPage({super.key});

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

          // 🔵 Hero
          const InvestingHeroSection(),
          const SizedBox(height: 40),

          // 🟦 Products (3‑card grid)
          const InvestingProductsSection(),
          const SizedBox(height: 40),

          // ⭐ NEW — Features Section
          const InvestingFeaturesSection(),
          const SizedBox(height: 40),

          // 🟩 Insights (3‑card grid)
          const InvestingInsightsSection(),
          const SizedBox(height: 40),

          // 🟧 Resources (stacked cards)
          const InvestingResourcesSection(),
          const SizedBox(height: 40),

          // 🔸 CTA
          const InvestingCTASection(),
          const SizedBox(height: 40),

          // 🔻 Footer (prefixed to avoid name collision)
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
