import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderSection(),
            MainSubNavigation(),
            SizedBox(height: 40),

            // 🔵 Hero
            InvestingHeroSection(),
            SizedBox(height: 40),

            // 🟦 Products (3‑card grid)
            InvestingProductsSection(),
            SizedBox(height: 40),

            // ⭐ NEW — Features Section
            InvestingFeaturesSection(),
            SizedBox(height: 40),

            // 🟩 Insights (3‑card grid)
            InvestingInsightsSection(),
            SizedBox(height: 40),

            // 🟧 Resources (stacked cards)
            InvestingResourcesSection(),
            SizedBox(height: 40),

            // 🔸 CTA
            InvestingCTASection(),
            SizedBox(height: 40),

            // 🔻 Footer
            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
