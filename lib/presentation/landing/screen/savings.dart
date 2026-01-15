import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/savings/savings_resources_section.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

class SavingsPage extends StatelessWidget {
  const SavingsPage({super.key});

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

            SavingsHeroSection(),
            SizedBox(height: 40),

            SavingsProductsSection(),
            SizedBox(height: 40),

            SavingsInsightsSection(),
            SizedBox(height: 40),

            SavingsResourcesSection(),
            SizedBox(height: 40),

            SavingsCTASection(),
            SizedBox(height: 40),

            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
