import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_five.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_four.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_seven.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_six.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_two.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:flutter/material.dart';

class LegalPage extends StatelessWidget {
  const LegalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const SecurityMarquee(),
          const SizedBox(height: 40),
          const LegalSectionPrivacy(),
          const LegalSectionSecurity(),
          const LegalSectionFraud(),
          const LegalSectionDisclosures(),
          const LegalSectionCookies(),
          const SizedBox(height: 40),
          const LegalSectionBusiness(),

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
