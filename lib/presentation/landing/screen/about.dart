import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_1.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only (hide on mobile)
          if (!isMobile) const MainSubNavigation(),

          const SizedBox(height: 40),
          const HeroMarqueeSection(),
          const SizedBox(height: 40),
          const ThreeCardSection(),
          const SizedBox(height: 40),
          const CareerPromoSection(),
          const SizedBox(height: 40),
          const AdditionalCardsSection(),
          const SizedBox(height: 40),
          const HistorySection(),
          const SizedBox(height: 40),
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
