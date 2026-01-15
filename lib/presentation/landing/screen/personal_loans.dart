import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/personal_loans/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/personal_loans/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/personal_loans/section_two.dart';
import 'package:flutter/material.dart';
import '../sections/index/header_section.dart';

class PersonalLoansPage extends StatelessWidget {
  const PersonalLoansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderSection(),
            MainSubNavigation(),
            PersonalLoansHeroBanner(),
            SizedBox(height: 40),
            PersonalLoansQuickStartCtaSection(),
            SizedBox(height: 40),
            PersonalLoanPromoSection(),
            SizedBox(height: 40),
            PersonalLoanToolsSection(),
            SizedBox(height: 40),
            PersonalLoansFaqSection(),
            PremiumFooter(),
            // Add promo, product grid, footer here
          ],
        ),
      ),
    );
  }
}
