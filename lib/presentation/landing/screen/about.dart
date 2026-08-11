import 'package:ecommerce_app/animation/animated_rain_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_1.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = AnimatedRainBackground(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const HeaderSection()
                .animate()
                .fade(duration: 600.ms)
                .moveY(begin: 20, end: 0),

            if (!isMobile)
              const MainSubNavigation().animate().fade(
                duration: 600.ms,
                delay: 150.ms,
              ),

            const SizedBox(height: 40),

            const HeroMarqueeSection()
                .animate()
                .fade(duration: 700.ms)
                .moveY(begin: 24, end: 0),

            const SizedBox(height: 40),

            const ThreeCardSection()
                .animate()
                .fade(duration: 700.ms)
                .moveY(begin: 24, end: 0),

            const SizedBox(height: 40),

            const CareerPromoSection()
                .animate()
                .fade(duration: 700.ms)
                .moveY(begin: 24, end: 0),

            const SizedBox(height: 40),

            const AdditionalCardsSection()
                .animate()
                .fade(duration: 700.ms)
                .moveY(begin: 24, end: 0),

            const SizedBox(height: 40),

            const HistorySection()
                .animate()
                .fade(duration: 700.ms)
                .moveY(begin: 24, end: 0),

            const SizedBox(height: 40),

            const about.PremiumFooter()
                .animate()
                .fade(duration: 600.ms)
                .moveY(begin: 20, end: 0),
          ],
        ),
      ),
    );

    if (isMobile) {
      return AppScaffold(body: content);
    }

    return Scaffold(backgroundColor: Colors.white, body: content);
  }
}
