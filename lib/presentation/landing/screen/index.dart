import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/disclosure.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/financial_and_community.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/login_promo_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/mortgage_and_mobile_apk_promo.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/product_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/promo_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/investor_benefits/investor_benefits_promo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../sections/index/header_section.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          // ⭐ HEADER — Fade + slight upward drift
          const HeaderSection()
              .animate()
              .fade(duration: 600.ms)
              .moveY(begin: 12, end: 0, curve: Curves.easeOutQuad),

          // ⭐ Desktop only — soft fade
          if (!isMobile)
            const MainSubNavigation().animate().fade(
              duration: 500.ms,
              delay: 150.ms,
            ),

          // ⭐ LOGIN PROMO — Luxury parallax + fade
          const LoginPromoSection()
              .animate()
              .fade(duration: 700.ms)
              .moveY(begin: 20, end: 0, curve: Curves.easeOutQuad)
              .then()
              .shimmer(duration: 1200.ms, delay: 300.ms),

          const SizedBox(height: 40),

          // ⭐ PROMO SECTION — Parallax + staggered fade
          const PromoSection()
              .animate()
              .fade(duration: 650.ms)
              .moveY(begin: 18, end: 0)
              .scale(
                begin: const Offset(0.98, 0.98),
                end: const Offset(1.0, 1.0),
              ),

          const SizedBox(height: 40),

          // ⭐ PRODUCT SECTION — stagger reveal
          const ProductSection()
              .animate()
              .fade(duration: 600.ms)
              .moveY(begin: 22, end: 0)
              .scale(
                begin: const Offset(0.97, 0.97),
                end: const Offset(1.0, 1.0),
              ),

          const SizedBox(height: 40),

          // ⭐ INVESTOR BENEFITS — premium parallax + glow pulse
          const InvestorBenefitsPromoSection()
              .animate()
              .fade(duration: 700.ms)
              .moveY(begin: 26, end: 0)
              .scale(
                begin: const Offset(0.98, 0.98),
                end: const Offset(1.0, 1.0),
              )
              .then()
              .shimmer(duration: 1500.ms, delay: 400.ms),

          const SizedBox(height: 40),

          // ⭐ MORTGAGE PROMO — fade + drift
          const MortgagePromoSection()
              .animate()
              .fade(duration: 600.ms)
              .moveY(begin: 20, end: 0)
              .scale(
                begin: const Offset(0.98, 0.98),
                end: const Offset(1.0, 1.0),
              ),

          const SizedBox(height: 40),

          // ⭐ MOBILE APP PROMO — parallax device mockup
          const MobileAppPromoSection()
              .animate()
              .fade(duration: 650.ms)
              .moveY(begin: 24, end: 0)
              .scale(
                begin: const Offset(0.98, 0.98),
                end: const Offset(1.0, 1.0),
              ),

          const SizedBox(height: 40),

          // ⭐ FINANCIAL GUIDANCE — staggered list reveal
          const FinancialGuidanceSection()
              .animate()
              .fade(duration: 600.ms)
              .moveY(begin: 18, end: 0),

          const SizedBox(height: 40),

          // ⭐ COMMUNITY — soft scale + fade
          const CommunitySection()
              .animate()
              .fade(duration: 650.ms)
              .scale(
                begin: const Offset(0.97, 0.97),
                end: const Offset(1.0, 1.0),
              ),

          const SizedBox(height: 30),

          // ⭐ DISCLOSURE — no animation (legal content)
          const DisclosureSection(),

          const SizedBox(height: 40),

          // ⭐ FOOTER — fade only
          const PremiumFooter().animate().fade(duration: 500.ms),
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
