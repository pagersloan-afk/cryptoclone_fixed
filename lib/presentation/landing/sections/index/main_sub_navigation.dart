import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/configs/theme/investors_brand.dart';

class MainSubNavigation extends StatelessWidget {
  const MainSubNavigation({super.key});
  @override
  Widget build(BuildContext context) => const Column(
    children: [MainNavigation(), SubNavigation()],
  );
}

class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});
  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context)?.settings.name ?? '';
    return Container(
      width: double.infinity,
      color: InvestorsBrand.navy,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 7),
            child: Wrap(
              spacing: 7,
              runSpacing: 3,
              children: [
                _item(context, '/landing', 'Home', route),
                _item(context, '/commercial', 'Commercial Financing', route),
                _item(context, '/business', 'Business Financing', route),
                _item(context, '/investing', 'Investing', route),
                _item(context, '/investor-benefits', 'Investor Relations', route),
                _item(context, '/about', 'About ISL', route),
                _item(context, '/press', 'Press & Media', route),
                _item(context, '/contact', 'Contact', route),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, String path, String label, String current) {
    final active = current == path;
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, path),
      style: TextButton.styleFrom(
        foregroundColor: active ? Colors.white : const Color(0xFFD4DDE4),
        backgroundColor: active ? InvestorsBrand.burgundy : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      child: Text(label, style: TextStyle(
        fontSize: 11, fontWeight: active ? FontWeight.w800 : FontWeight.w600,
      )),
    );
  }
}

class SubNavigation extends StatelessWidget {
  const SubNavigation({super.key});
  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context)?.settings.name ?? '';
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: InvestorsBrand.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Wrap(
              spacing: 4,
              runSpacing: 2,
              children: [
                _item(context, '/mortgage-tools', 'Mortgage Tools', route),
                _item(context, '/home-loans', 'Home Loans', route),
                _item(context, '/dscr-rental', 'DSCR Rental', route),
                _item(context, '/fix-and-flip', 'Fix & Flip', route),
                _item(context, '/new-construction', 'Construction', route),
                _item(context, '/entertainment', 'Entertainment & Film', route),
                _item(context, '/mutual-funds', 'Mutual Funds', route),
                _item(context, '/recent-deals', 'Recent Transactions', route),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, String path, String label, String current) {
    final active = current == path;
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, path),
      style: TextButton.styleFrom(
        foregroundColor: active ? InvestorsBrand.burgundy : InvestorsBrand.body,
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      ),
      child: Text(label, style: TextStyle(
        fontSize: 10, fontWeight: active ? FontWeight.w800 : FontWeight.w600,
      )),
    );
  }
}
