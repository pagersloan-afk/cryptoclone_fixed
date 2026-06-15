import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Color(0xFFB31B1B),
        border: Border(bottom: BorderSide(color: Colors.yellow, width: 3)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 32,
          vertical: isMobile ? 12 : 15,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ⭐ MOBILE HEADER ROW WITH DRAWER ICON
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.menu, color: Colors.white),
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/landing');
                          },
                          child: const Text(
                            'INVESTORS SOLUTION LLC (IGEG)',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),

                        // Balances the left icon visually
                        const SizedBox(width: 48),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ⭐ MOBILE NAV ROW
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _navLink(
                          context,
                          'ATM/Locations',
                          '/locations',
                          isMobile,
                        ),
                        _navLink(context, 'Contact', '/contact', isMobile),
                        const Icon(Icons.search, color: Colors.white, size: 20),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Color(0xFFB31B1B),
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            elevation: 2,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, '/signin');
                          },
                          child: const Text('Sign In'),
                        ),
                      ],
                    ),
                  ],
                )
              // ⭐ DESKTOP HEADER
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/landing');
                      },
                      child: const Text(
                        'INVESTORS SOLUTION LLC (IGEG)',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        _navLink(
                          context,
                          'ATM/Locations',
                          '/locations',
                          isMobile,
                        ),
                        _navLink(context, 'Contact', '/contact', isMobile),
                        const Icon(Icons.search, color: Colors.white, size: 20),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Color(0xFFB31B1B),
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            elevation: 2,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, '/signin');
                          },
                          child: const Text('Sign In'),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _navLink(
    BuildContext context,
    String label,
    String route,
    bool isMobile,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, route);
        },
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: isMobile ? 14 : 16,
          ),
        ),
      ),
    );
  }
}
