import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_cta_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_hero_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_insights_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_products_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/business/business_resources_section.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

class BusinessPage extends StatelessWidget {
  const BusinessPage({super.key});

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

            BusinessHeroSection(),
            SizedBox(height: 40),

            BusinessProductsSection(),
            SizedBox(height: 40),

            BusinessInsightsSection(),
            SizedBox(height: 40),

            BusinessResourcesSection(),
            SizedBox(height: 40),

            BusinessCTASection(),
            SizedBox(height: 40),

            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
