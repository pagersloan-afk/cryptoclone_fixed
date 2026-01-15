import 'package:flutter/material.dart';

/// 🧠 Tools and Resources Section
class ToolsSection extends StatelessWidget {
  const ToolsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      color: const Color(0xFFEEEEEE),
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 32 : 48,
        horizontal: isMobile ? 16 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Investor Tools",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFC20000),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // Tools Grid
          isMobile
              ? Column(
                  children: const [
                    ToolCard(
                      imageAsset: "assets/images/tool-arv.webp",
                      title: "ARV Calculator",
                      linkText: "Estimate After Repair Value >",
                      route: "/tools/arv",
                    ),
                    SizedBox(height: 20),
                    ToolCard(
                      imageAsset: "assets/images/tool-budget.webp",
                      title: "Renovation Estimator",
                      linkText: "Plan your rehab costs >",
                      route: "/tools/budget",
                    ),
                    SizedBox(height: 20),
                    ToolCard(
                      imageAsset: "assets/images/tool-compare.png",
                      title: "Compare Loan Options",
                      linkText: "Explore fix & flip vs DSCR >",
                      route: "/loans/compare",
                    ),
                  ],
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    ToolCard(
                      imageAsset: "assets/images/tool-arv.webp",
                      title: "ARV Calculator",
                      linkText: "Estimate After Repair Value >",
                      route: "/tools/arv",
                    ),
                    ToolCard(
                      imageAsset: "assets/images/tool-budget.webp",
                      title: "Renovation Estimator",
                      linkText: "Plan your rehab costs >",
                      route: "/tools/budget",
                    ),
                    ToolCard(
                      imageAsset: "assets/images/tool-compare.png",
                      title: "Compare Loan Options",
                      linkText: "Explore fix & flip vs DSCR >",
                      route: "/loans/compare",
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class ToolCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String linkText;
  final String route;

  const ToolCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.linkText,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      width: isMobile ? double.infinity : 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              imageAsset,
              fit: BoxFit.cover,
              height: isMobile ? 100 : 120,
              width: double.infinity,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, route);
            },
            child: Text(
              linkText,
              style: TextStyle(
                color: const Color(0xFFC20000),
                fontWeight: FontWeight.bold,
                fontSize: isMobile ? 12 : 14,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
