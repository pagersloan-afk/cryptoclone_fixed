import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart';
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            // 🔵 Hero Banner
            HeaderSection(),
            MainSubNavigation(),
            FixFlipHeroBanner(),
            SizedBox(height: 40),
            FlipStepSection(),
            SizedBox(height: 40),
            FixFlipPromoSection(),
            SizedBox(height: 40),
            ToolsSection(),
            SizedBox(height: 40),
            FixFlipFaqSection(),
            SizedBox(height: 40),
            PremiumFooter(),
          ],
        ),
      ),
    );
  }
}
