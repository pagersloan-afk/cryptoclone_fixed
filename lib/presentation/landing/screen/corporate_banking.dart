import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/corporate_banking/corporate_banking_resources_section.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

class CorporateBankingPage extends StatelessWidget {
  const CorporateBankingPage({super.key});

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

            CorporateBankingHeroSection(),
            SizedBox(height: 40),

            CorporateBankingProductsSection(),
            SizedBox(height: 40),

            CorporateBankingInsightsSection(),
            SizedBox(height: 40),

            CorporateBankingResourcesSection(),
            SizedBox(height: 40),

            CorporateBankingCTASection(),
            SizedBox(height: 40),

            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
