import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/fix_and_flip/section_five.dart';
import 'package:ecommerce_app/presentation/landing/sections/fix_and_flip/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/fix_and_flip/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/fix_and_flip/section_two.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';

class FixAndFlipPage extends StatelessWidget {
  const FixAndFlipPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const FixFlipHeroBanner(),
          const SizedBox(height: 40),
          const FlipStepSection(),
          const SizedBox(height: 40),
          const FixFlipPromoSection(),
          const SizedBox(height: 40),
          const ToolsSection(),
          const SizedBox(height: 40),
          const FixFlipFaqSection(),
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
