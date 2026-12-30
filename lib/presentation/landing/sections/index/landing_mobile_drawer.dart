import 'package:flutter/material.dart';
import '../../theme/landing_brand.dart';

/// Mobile navigation drawer scoped to the public landing page only.
class LandingMobileDrawer extends StatelessWidget {
  const LandingMobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name ?? '';
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [LandingBrand.navy, LandingBrand.deepBurgundy],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.account_balance_rounded, color: Colors.white, size: 30),
                  SizedBox(height: 16),
                  Text(
                    'INVESTORS SOLUTION LLC',
                    style: TextStyle(
                      color: Colors.white, fontSize: 16,
                      fontWeight: FontWeight.w900, letterSpacing: .6,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'PRIVATE CREDIT  •  STRUCTURED FINANCE',
                    style: TextStyle(
                      color: Color(0xFFD9A7A9), fontSize: 9,
                      fontWeight: FontWeight.w700, letterSpacing: .8,
                    ),
                  ),
                ],
              ),
            ),
            _sectionLabel('COMPANY'),
            _navItem(context, 'Home', '/landing', currentRoute),
            _navItem(context, 'About Investors Solution', '/about', currentRoute),
            _navItem(context, 'Contact', '/contact', currentRoute),
            _navItem(context, 'Recent Transactions', '/recent-deals', currentRoute),
            _navItem(context, 'Press & Media', '/press', currentRoute),
            const Divider(height: 26, indent: 18, endIndent: 18),
            _sectionLabel('FINANCING'),
            _navItem(context, 'Commercial Financing', '/commercial', currentRoute),
            _navItem(context, 'Business Financing', '/business', currentRoute),
            _navItem(context, 'Home Loans', '/home-loans', currentRoute),
            _navItem(context, 'Mortgage & Real Estate Tools', '/mortgage-tools', currentRoute),
            _navItem(context, 'Personal Loans', '/personal-loans', currentRoute),
            _navItem(context, 'Auto Loans', '/auto-loans', currentRoute),
            _navItem(context, 'DSCR Rental Loans', '/dscr-rental', currentRoute),
            _navItem(context, 'Fix & Flip Financing', '/fix-and-flip', currentRoute),
            _navItem(context, 'New Construction', '/new-construction', currentRoute),
            _navItem(context, 'Entertainment & Film', '/entertainment', currentRoute),
            const Divider(height: 26, indent: 18, endIndent: 18),
            _sectionLabel('INVESTMENT'),
            _navItem(context, 'Investing', '/investing', currentRoute),
            _navItem(context, 'Investor Relations', '/investor-benefits', currentRoute),
            _navItem(context, 'Mutual Funds', '/mutual-funds', currentRoute),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: LandingBrand.burgundy,
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/signin');
                },
                child: const Text('Client Login'),
              ),
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 7),
    child: Text(
      text,
      style: const TextStyle(
        color: LandingBrand.muted, fontSize: 10,
        fontWeight: FontWeight.w800, letterSpacing: 1.3,
      ),
    ),
  );

  Widget _navItem(
    BuildContext context, String title, String route, String currentRoute,
  ) {
    final active = currentRoute == route;
    return Container(
      color: active ? LandingBrand.paleRed : Colors.transparent,
      child: ListTile(
        dense: true,
        leading: active
            ? const Icon(Icons.circle, size: 8, color: LandingBrand.burgundy)
            : const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: LandingBrand.muted),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? LandingBrand.burgundy : LandingBrand.navy,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          if (!active) Navigator.pushNamed(context, route);
        },
      ),
    );
  }
}
