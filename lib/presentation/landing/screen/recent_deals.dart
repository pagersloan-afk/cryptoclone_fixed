import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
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
import '../sections/index/header_section.dart';

class RecentDealsPage extends StatelessWidget {
  const RecentDealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderSection(),
            MainSubNavigation(),
            HeroBannerSection(),
            SizedBox(height: 40),
            RecentDealsGridSection(),
            SizedBox(height: 40),
            DealCardsSection(),
            SizedBox(height: 40),
            DealCardsSectionTwo(),
            SizedBox(height: 40),
            DealCardsSectionThree(),
            SizedBox(height: 40),
            DealCardsSectionFour(),
            SizedBox(height: 40),
            DealCardsSectionFive(),
            SizedBox(height: 40),
            DealCardsSectionSix(),
            SizedBox(height: 40),
            CTABannerSection(),
            SizedBox(height: 40),
            PremiumFooter(),
            // Add promo, product grid, footer here
          ],
        ),
      ),
    );
  }
}
