import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_five.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_four.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_one.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_seven.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_six.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_three.dart';
import 'package:ecommerce_app/presentation/landing/sections/legal/section_two.dart';
import 'package:flutter/material.dart';
import '../sections/index/header_section.dart';

class LegalPage extends StatelessWidget {
  const LegalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderSection(),
            MainSubNavigation(),
            SecurityMarquee(),
            SizedBox(height: 40),
            LegalSectionPrivacy(),
            LegalSectionSecurity(),
            LegalSectionFraud(),
            LegalSectionDisclosures(),
            LegalSectionCookies(),
            SizedBox(height: 40),
            LegalSectionBusiness(),
            PremiumFooter(),

            // Add promo, product grid, footer here
          ],
        ),
      ),
    );
  }
}
