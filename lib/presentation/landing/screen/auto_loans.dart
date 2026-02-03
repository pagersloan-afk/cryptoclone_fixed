import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/auto_loans/section_1.dart';
import 'package:ecommerce_app/presentation/landing/sections/auto_loans/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/footer.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:flutter/material.dart';
import '../sections/index/header_section.dart';

class AutoLoansPage extends StatelessWidget {
  const AutoLoansPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only (hide on mobile)
          if (!isMobile) const MainSubNavigation(),

          const AutoLoansHeroBanner(),
          const SizedBox(height: 40),
          const QuickStartCTA(),
          const SizedBox(height: 40),
          const AutoLoanPromoCards(),
          const SizedBox(height: 40),
          const AutoLoanToolsSection(),
          const SizedBox(height: 40),
          const AutoLoansFAQSection(),
          const SizedBox(height: 30),
          const PremiumFooter(),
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
