import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/disclosure.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/financial_and_community.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/login_promo_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/mortgage_and_mobile_apk_promo.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/product_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/promo_section.dart';
import 'package:flutter/material.dart';
import '../sections/index/header_section.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only
          if (!isMobile) const MainSubNavigation(),

          const LoginPromoSection(),
          const SizedBox(height: 40),
          const PromoSection(),
          const SizedBox(height: 40),
          const ProductSection(),
          const SizedBox(height: 40),
          const MortgagePromoSection(),
          const SizedBox(height: 40),
          const MobileAppPromoSection(),
          const SizedBox(height: 40),
          const FinancialGuidanceSection(),
          const SizedBox(height: 40),
          const CommunitySection(),
          const SizedBox(height: 30),
          const DisclosureSection(),
          const SizedBox(height: 40),
          const PremiumFooter(),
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
