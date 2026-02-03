import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';

import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_four.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/new_construction_loans/section_two.dart';
import 'package:flutter/material.dart';

class NewConstructionPage extends StatelessWidget {
  const NewConstructionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const NewConstructionImageCard(),
          const SizedBox(height: 40),

          const NewConstructionTextSection(),
          const SizedBox(height: 40),

          const ConstructionStrategySection(),
          const SizedBox(height: 40),

          const ConstructionPromoSection(),
          const SizedBox(height: 40),

          const NewConstructionTermsSection(),
          const SizedBox(height: 40),

          const NewConstructionProcessSection(),
          const SizedBox(height: 40),

          const NewConstructionBorrowerRequirementsSection(),
          const SizedBox(height: 40),

          const NewConstructionFaqSection(),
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
