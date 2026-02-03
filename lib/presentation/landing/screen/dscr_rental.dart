import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_five_and_six.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_seven.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_two.dart';
import 'package:ecommerce_app/presentation/landing/sections/dscr_loans/section_four.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:flutter/material.dart';

class DscrRentalPage extends StatelessWidget {
  const DscrRentalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const SizedBox(height: 40),
          const DscrHeroBannerSection(),
          const SizedBox(height: 40),
          const RentalStrategySection(),
          const SizedBox(height: 40),
          const DscrPromoSection(),
          const SizedBox(height: 40),
          const TermsSection(),
          const SizedBox(height: 40),
          const ProcessSection(),
          const SizedBox(height: 40),
          const BorrowerRequirementsSection(),
          const SizedBox(height: 40),
          const FaqSection(),
          const SizedBox(height: 40),

          // ⭐ Use prefixed footer to avoid name collision
          const about.PremiumFooter(),
        ],
      ),
    );

    // ⭐ MOBILE → AppScaffold WITHOUT AppBar (drawer only)
    if (isMobile) {
      return AppScaffold(body: content);
    }

    // ⭐ DESKTOP → original layout
    return Scaffold(backgroundColor: Colors.white, body: content);
  }
}
