import 'package:flutter/material.dart';

class InvestingInsightsSection extends StatelessWidget {
  const InvestingInsightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final insights = [
      {
        "img": "assets/images/market-outlook.jpg",
        "title": "2026 Market Outlook",
        "desc":
            "Insights from the INVESTORS SOLUTION LLC Investment Institute on global markets, inflation trends, and long‑term opportunities.",
        "button": "View outlook",
      },
      {
        "img": "assets/images/portfolio-strategy.jpg",
        "title": "Portfolio Strategy Update",
        "desc":
            "Weekly guidance on asset allocation, risk positioning, and investment themes shaping the year.",
        "button": "Read update",
      },
      {
        "img": "assets/images/wealth-planning.jpg",
        "title": "Wealth Planning Essentials",
        "desc":
            "Build a long‑term plan with tax‑efficient strategies, retirement preparation, and estate considerations.",
        "button": "Explore planning",
      },
    ];

    return Container(
      color: const Color(0xFFF4F4F4),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isMobile ? 1 : 3,
          crossAxisSpacing: isMobile ? 12 : 20,
          mainAxisSpacing: isMobile ? 16 : 20,
          childAspectRatio: isMobile ? 0.9 : 0.85,
        ),
        itemCount: insights.length,
        itemBuilder: (context, index) {
          final card = insights[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.asset(
                    card["img"]!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  card["title"]!,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 14 : 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  card["desc"]!,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 12 : 13,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00704A),
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, isMobile ? 36 : 40),
                  ),
                  child: Text(
                    card["button"]!,
                    style: TextStyle(
                      fontSize: isMobile ? 13 : 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
