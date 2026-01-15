import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/premier/premier_relationship_section.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

class PremierPage extends StatelessWidget {
  const PremierPage({super.key});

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

            PremierHeroSection(),
            SizedBox(height: 40),

            PremierProductsSection(),
            SizedBox(height: 40),

            PremierInsightsSection(),
            SizedBox(height: 40),

            PremierRelationshipSection(),
            SizedBox(height: 40),

            PremierCTASection(),
            SizedBox(height: 40),

            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
