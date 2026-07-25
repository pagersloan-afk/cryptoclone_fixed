import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/navigation/mobile_drawer.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/navigation/investor_sidebar_wrapper.dart';

class InvestorDashboardShell extends StatelessWidget {
  final Widget child;

  const InvestorDashboardShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),

      drawer: isMobile ? const MobileDrawer() : null,

      body: Row(
        children: [
          if (!isMobile)
            const SizedBox(width: 240, child: InvestorSidebarWrapper()),

          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isMobile ? double.infinity : 1100,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
