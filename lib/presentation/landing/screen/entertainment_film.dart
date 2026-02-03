import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/entertainment/section_1_hero.dart';
import 'package:ecommerce_app/presentation/landing/sections/entertainment/section_2_overview.dart';
import 'package:ecommerce_app/presentation/landing/sections/entertainment/section_3_financing_types.dart';
import 'package:ecommerce_app/presentation/landing/sections/entertainment/section_4_process.dart';
import 'package:ecommerce_app/presentation/landing/sections/entertainment/section_5_cta.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class EntertainmentFilmPage extends StatelessWidget {
  const EntertainmentFilmPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          // HERO
          const EntertainmentHeroSection(),
          const SizedBox(height: 40),

          // OVERVIEW
          const EntertainmentOverviewSection(),
          const SizedBox(height: 40),

          // TYPES OF FINANCING
          const EntertainmentFinancingTypesSection(),
          const SizedBox(height: 40),

          // PROCESS
          const EntertainmentProcessSection(),
          const SizedBox(height: 40),

          // CTA
          const EntertainmentCTASection(),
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
