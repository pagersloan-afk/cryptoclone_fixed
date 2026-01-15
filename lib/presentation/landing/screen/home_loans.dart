import 'package:ecommerce_app/presentation/landing/sections/home_loans/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/home_loans/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/home_loans/section_two.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';
import '../sections/index/header_section.dart';

class HomeLoansPage extends StatelessWidget {
  const HomeLoansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderSection(),
            MainSubNavigation(),
            HomeLoansHeroBanner(),
            SizedBox(height: 40),
            QuickStartCtaSection(),
            SizedBox(height: 40),
            HomebuyingPromoSection(),
            SizedBox(height: 40),
            MortgageToolsSection(),
            SizedBox(height: 40),
            HomeLoansFaqSection(),
            SizedBox(height: 40),
            PremiumFooter(),
            // Add promo, product grid, footer here
          ],
        ),
      ),
    );
  }
}
