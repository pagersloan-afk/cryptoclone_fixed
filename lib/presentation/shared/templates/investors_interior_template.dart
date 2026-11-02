import 'package:flutter/material.dart';
import '../../../core/configs/theme/investors_brand.dart';
import '../../landing/sections/index/header_section.dart';
import '../../landing/sections/index/main_sub_navigation.dart';
import 'investors_footer_template.dart';
import '../../landing/sections/index/landing_mobile_drawer.dart';

/// Reusable shell for service, company, legal, contact and information pages.
class InvestorsInteriorTemplate extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final String? breadcrumb;
  final Widget? heroTrailing;
  final bool showFooter;
  final bool showContactNavigation;

  const InvestorsInteriorTemplate({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    this.breadcrumb,
    this.heroTrailing,
    this.showFooter = true,
    this.showContactNavigation = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: InvestorsBrand.canvas,
      drawer: const LandingMobileDrawer(),
      body: SelectionArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: showContactNavigation
                  ? Column(
                      children: [
                        const HeaderSection(),
                        if (MediaQuery.sizeOf(context).width >= 600)
                          const MainSubNavigation(),
                      ],
                    )
                  : _InteriorHeader(),
            ),
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                color: InvestorsBrand.navy,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: InvestorsBrand.contentMaxWidth,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.sizeOf(context).width < 700 ? 22 : 36,
                        vertical: 54,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (breadcrumb != null) ...[
                                  Text(
                                    breadcrumb!.toUpperCase(),
                                    style: const TextStyle(
                                      color: Color(0xFFD6A4A6),
                                      fontSize: 10, letterSpacing: 1.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                Text(
                                  eyebrow.toUpperCase(),
                                  style: const TextStyle(
                                    color: Color(0xFFD6A4A6),
                                    fontSize: 11, letterSpacing: 2,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  title,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: MediaQuery.sizeOf(context).width < 700 ? 32 : 44,
                                    height: 1.12, fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ConstrainedBox(
                                  constraints: const BoxConstraints(maxWidth: 760),
                                  child: Text(
                                    subtitle,
                                    style: const TextStyle(
                                      color: Color(0xFFD5DDE4),
                                      fontSize: 15, height: 1.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (heroTrailing != null) ...[
                            const SizedBox(width: 24),
                            if (MediaQuery.sizeOf(context).width >= 850)
                              heroTrailing!,
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: InvestorsBrand.contentMaxWidth,
                  ),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      MediaQuery.sizeOf(context).width < 700 ? 18 : 36,
                      42, MediaQuery.sizeOf(context).width < 700 ? 18 : 36, 56,
                    ),
                    child: child,
                  ),
                ),
              ),
            ),
            if (showFooter)
              const SliverToBoxAdapter(child: InvestorsFooterTemplate()),
          ],
        ),
      ),
    );
  }
}

class _InteriorHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 18 : 36, vertical: 17,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Row(
            children: [
              const Icon(Icons.account_balance, color: InvestorsBrand.burgundy, size: 27),
              const SizedBox(width: 11),
              const Expanded(
                child: Text(
                  'INVESTORS SOLUTION LLC',
                  style: TextStyle(
                    color: InvestorsBrand.navy, fontWeight: FontWeight.w900,
                    fontSize: 15, letterSpacing: 0.7,
                  ),
                ),
              ),
              if (!mobile) ...[
                _nav(context, 'Home', '/landing'),
                _nav(context, 'Financing', '/commercial'),
                _nav(context, 'Investing', '/investing'),
                _nav(context, 'About', '/about'),
                _nav(context, 'Press', '/press'),
                _nav(context, 'Contact', '/contact'),
                const SizedBox(width: 10),
              ] else
                Builder(
                  builder: (context) => IconButton(
                    tooltip: 'Open navigation',
                    onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
                    icon: const Icon(Icons.menu_rounded, color: InvestorsBrand.navy),
                  ),
                ),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/signin'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: InvestorsBrand.burgundy,
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
                child: const Text('Client Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _nav(BuildContext context, String label, String route) => TextButton(
    onPressed: () => Navigator.pushNamed(context, route),
    style: TextButton.styleFrom(foregroundColor: InvestorsBrand.navy),
    child: Text(label),
  );
}
