import 'dart:html' as html;
import 'package:ecommerce_app/common/app_scaffold.dart';
import 'package:ecommerce_app/presentation/landing/sections/contact/contact_form_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/contact/section_1.dart';
import 'package:ecommerce_app/presentation/landing/sections/contact/section_2.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/main_sub_navigation.dart';
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';
import 'package:ecommerce_app/presentation/landing/sections/about/section_2.dart'
    as about;
import 'package:flutter/material.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  @override
  void initState() {
    super.initState();

    // ⭐ Show map ONLY on this page
    html.document.body?.classes.add('contact-page');
  }

  @override
  void dispose() {
    // ⭐ Hide map when leaving this page
    html.document.body?.classes.remove('contact-page');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    final content = SingleChildScrollView(
      child: Column(
        children: [
          const HeaderSection(),

          // ⭐ Desktop only — hide on mobile
          if (!isMobile) const MainSubNavigation(),

          const ContactHeroBanner(),
          const SizedBox(height: 40),
          const ContactFormSection(),
          const SizedBox(height: 40),
          const ContactLocationSection(),
          const SizedBox(height: 30),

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
