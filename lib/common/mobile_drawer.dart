import 'package:flutter/material.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name ?? '';

    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.black),
            child: Text(
              'IGEG Vault',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          // ⭐ MAIN NAVIGATION
          _sectionLabel('Main Navigation'),
          _navItem(context, 'Personal', '/landing', currentRoute),
          _navItem(context, 'Investing & Wealth', '/investing', currentRoute),
          _navItem(context, 'Business', '/business', currentRoute),
          _navItem(context, 'Commercial', '/commercial', currentRoute),
          _navItem(
            context,
            'Corporate Banking',
            '/corporate-banking',
            currentRoute,
          ),
          _navItem(
            context,
            'Investor Benefits',
            '/investor-benefits',
            currentRoute,
          ), // ⭐ NEW
          _navItem(context, 'About IGEG', '/about', currentRoute),
          _navItem(context, 'Press & Media', '/', currentRoute),

          const Divider(height: 30),

          // ⭐ SUB NAVIGATION
          _sectionLabel('Products & Services'),
          _navItem(context, 'Checking', '/checking', currentRoute),
          _navItem(context, 'Savings & CDs', '/savings', currentRoute),
          _navItem(
            context,
            'Entertainment & Film Financing',
            '/entertainment',
            currentRoute,
          ),
          _navItem(context, 'Home Loans', '/home-loans', currentRoute),
          _navItem(context, 'Personal Loans', '/personal-loans', currentRoute),
          _navItem(context, 'Auto Loans', '/auto-loans', currentRoute),
          _navItem(context, 'Premier', '/premier', currentRoute),
          _navItem(context, 'Mutual Funds', '/mutual-funds', currentRoute),
          _navItem(
            context,
            'Fix and Flip Loans',
            '/fix-and-flip',
            currentRoute,
          ),
          _navItem(context, 'DSCR Rental Loans', '/dscr-rental', currentRoute),
          _navItem(
            context,
            'New Construction Loans',
            '/new-construction',
            currentRoute,
          ),
          _navItem(context, 'Recent Deals', '/recent-deals', currentRoute),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    String title,
    String route,
    String currentRoute,
  ) {
    final bool isActive = currentRoute == route;

    return Container(
      color: isActive
          ? const Color(0xFFF2E8E8)
          : Colors.transparent, // subtle highlight
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? const Color(0xFFB31B1B) : Colors.black,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          if (!isActive) {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }
}
