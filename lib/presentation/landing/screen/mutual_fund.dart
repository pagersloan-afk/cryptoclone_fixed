import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

import 'package:ecommerce_app/presentation/landing/sections/mutual_fund/endorsements_and_apply_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/mutual_fund/fund_highlights_comparison_performance.dart';
import 'package:ecommerce_app/presentation/landing/sections/mutual_fund/mutual_fund_disclosure_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/mutual_fund/mutual_funds_and_hero_banner.dart';
import 'package:ecommerce_app/presentation/landing/sections/mutual_fund/mutual_funds_and_market_canvas.dart';
import 'package:ecommerce_app/presentation/landing/sections/mutual_fund/testimonials_section.dart';
import 'package:flutter/material.dart';

class MutualFundsPage extends StatelessWidget {
  const MutualFundsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const MutualFundsHeroBanner(),
          const SizedBox(height: 40),

          const MarketCanvasSection(),
          const SizedBox(height: 40),

          const FundHighlightsSection(),
          const SizedBox(height: 40),

          const FundComparisonSection(),
          const SizedBox(height: 40),

          const PerformanceSection(),
          const SizedBox(height: 40),

          const TestimonialsSection(),
          const SizedBox(height: 40),

          const EndorsementsSection(),
          const SizedBox(height: 40),

          const ApplySection(),
          const SizedBox(height: 40),

          const MutualFundDisclosureSection(),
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
