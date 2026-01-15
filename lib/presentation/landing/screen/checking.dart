import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/checking/checking_resources_section.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

class CheckingPage extends StatelessWidget {
  const CheckingPage({super.key});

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

            CheckingHeroSection(),
            SizedBox(height: 40),

            CheckingProductsSection(),
            SizedBox(height: 40),

            CheckingInsightsSection(),
            SizedBox(height: 40),

            CheckingResourcesSection(),
            SizedBox(height: 40),

            CheckingCTASection(),
            SizedBox(height: 40),

            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
