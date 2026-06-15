import 'package:flutter/material.dart';

class CorporateBankingInsightsSection extends StatelessWidget {
  const CorporateBankingInsightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final insights = [
      {
        "img": "assets/images/corporate-risk.jpg",
        "title": "Managing Enterprise Risk",
        "desc":
            "Strategies for navigating credit, liquidity, and operational risk at scale.",
        "button": "Learn more",
      },
      {
        "img": "assets/images/global-markets.jpg",
        "title": "Global Market Outlook",
        "desc":
            "Insights on currency, commodities, and international economic trends.",
        "button": "View insights",
      },
      {
        "img": "assets/images/corporate-strategy.jpg",
        "title": "Corporate Strategy",
        "desc":
            "Guidance on mergers, acquisitions, and long‑term capital planning.",
        "button": "Explore strategy",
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
