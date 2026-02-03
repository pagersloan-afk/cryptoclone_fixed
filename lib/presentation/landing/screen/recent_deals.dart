import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

import 'package:ecommerce_app/presentation/landing/sections/recent_deals/cta_banner.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/deal_card3.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/deal_card4.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/deal_card5.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/deal_card6.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/deal_cards1.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/deal_cards2.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/hero_banner.dart';
import 'package:ecommerce_app/presentation/landing/sections/recent_deals/recent_deals_grid.dart';

import 'package:flutter/material.dart';

class RecentDealsPage extends StatelessWidget {
  const RecentDealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const HeroBannerSection(),
          const SizedBox(height: 40),

          const RecentDealsGridSection(),
          const SizedBox(height: 40),

          const DealCardsSection(),
          const SizedBox(height: 40),

          const DealCardsSectionTwo(),
          const SizedBox(height: 40),

          const DealCardsSectionThree(),
          const SizedBox(height: 40),

          const DealCardsSectionFour(),
          const SizedBox(height: 40),

          const DealCardsSectionFive(),
          const SizedBox(height: 40),

          const DealCardsSectionSix(),
          const SizedBox(height: 40),

          const CTABannerSection(),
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
