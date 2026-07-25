import 'package:flutter/material.dart';

/// This widget is the actual header UI you designed.
/// It will be pinned using SliverPersistentHeader.
class DashboardHeader extends StatelessWidget {
  final Map<String, dynamic> user;
  final bool isMobile;

  const DashboardHeader({
    super.key,
    required this.user,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      color:
          Colors.black, // keep solid background so it doesn't flicker on scroll
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ⭐ MOBILE DRAWER ICON (inline with greeting)
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white, size: 26),
              padding: EdgeInsets.zero,
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),

          const SizedBox(width: 12),

          // ⭐ GREETING TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome back, ${user["firstName"] ?? ""} 👋",
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Here’s your investment overview and opportunities",
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// This delegate pins the header at the top of the screen.
class DashboardHeaderDelegate extends SliverPersistentHeaderDelegate {
  final DashboardHeader header;

  DashboardHeaderDelegate({required this.header});

  @override
  double get minExtent => 80; // fixed height
  @override
  double get maxExtent => 80;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.black, // ensure background stays solid
      child: header,
    );
  }

  @override
  bool shouldRebuild(DashboardHeaderDelegate oldDelegate) {
    return oldDelegate.header != header;
  }
}
