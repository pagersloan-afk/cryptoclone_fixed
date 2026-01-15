import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_five_and_six.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_seven.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_two.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_four.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';
import '../sections/index/header_section.dart';

class DscrRentalPage extends StatelessWidget {
  const DscrRentalPage({super.key});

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
            DscrHeroBannerSection(),
            SizedBox(height: 40),
            RentalStrategySection(),
            SizedBox(height: 40),
            DscrPromoSection(),
            SizedBox(height: 40),
            TermsSection(),
            SizedBox(height: 40),
            ProcessSection(),
            SizedBox(height: 40),
            BorrowerRequirementsSection(),
            SizedBox(height: 40),
            FaqSection(),
            SizedBox(height: 40),
            PremiumFooter(),

            // Add promo, product grid, footer here
          ],
        ),
      ),
    );
  }
}
