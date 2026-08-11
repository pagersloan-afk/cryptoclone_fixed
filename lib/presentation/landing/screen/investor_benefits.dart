import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/investor_benefits/investor_benefits_CTA.dart';
import 'package:ecommerce_app/presentation/landing/sections/investor_benefits/investor_benefits_grid.dart';
import 'package:ecommerce_app/presentation/landing/sections/investor_benefits/investor_benefits_hero.dart';
import 'package:ecommerce_app/presentation/landing/sections/investor_benefits/investor_benefits_promo.dart';
import 'package:flutter/material.dart';

class InvestorBenefitsPage extends StatelessWidget {
  const InvestorBenefitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          if (!isMobile) const MainSubNavigation(),

          const SizedBox(height: 40),
          const InvestorBenefitsHeroSection(),
          const SizedBox(height: 40),
          const InvestorBenefitsPromoSection(),
          const SizedBox(height: 40),
          const InvestorBenefitsGridSection(),
          const SizedBox(height: 40),
          const InvestorBenefitsCTASection(),
          const SizedBox(height: 40),
          const PremiumFooter(),
        ],
      ),
    );

    if (isMobile) {
      return AppScaffold(body: content);
    }

    return Scaffold(backgroundColor: Colors.white, body: content);
  }
}
