import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_four.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_two.dart';
import 'package:flutter/material.dart';

class NewConstructionPage extends StatelessWidget {
  const NewConstructionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            // 🔵 Hero Banner
            HeaderSection(),
            MainSubNavigation(),
            NewConstructionImageCard(),
            SizedBox(height: 40),
            NewConstructionTextSection(),
            SizedBox(height: 40),
            ConstructionStrategySection(),
            SizedBox(height: 40),
            ConstructionPromoSection(),
            SizedBox(height: 40),
            NewConstructionTermsSection(),
            SizedBox(height: 40),
            NewConstructionProcessSection(),
            SizedBox(height: 40),
            NewConstructionBorrowerRequirementsSection(),
            SizedBox(height: 40),
            NewConstructionFaqSection(),
            SizedBox(height: 40),
            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
