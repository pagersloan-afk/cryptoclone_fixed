import 'package:flutter/material.dart';
import 'mobile_drawer.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;

  const AppScaffold({super.key, required this.body, this.appBar});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      appBar: appBar,
      drawer: isMobile ? const MobileDrawer() : null,
      body: body,
    );
  }
}
