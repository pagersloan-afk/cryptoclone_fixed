import 'package:flutter/material.dart';

class PremierInsightsSection extends StatelessWidget {
  const PremierInsightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Insights for Premier Clients",
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: isMobile ? 20 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 24),

          isMobile
              ? Column(
                  children: [
                    _insightCard(
                      "assets/images/wealth-planning.jpg",
                      "Wealth Planning Essentials",
                    ),
                    const SizedBox(height: 20),
                    _insightCard(
                      "assets/images/market-insights.jpg",
                      "Market Insights for 2026",
                    ),
                    const SizedBox(height: 20),
                    _insightCard(
                      "assets/images/lifestyle-premier.jpg",
                      "Lifestyle & Financial Balance",
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: _insightCard(
                        "assets/images/wealth-planning.jpg",
                        "Wealth Planning Essentials",
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _insightCard(
                        "assets/images/market-insights.jpg",
                        "Market Insights for 2026",
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _insightCard(
                        "assets/images/lifestyle-premier.jpg",
                        "Lifestyle & Financial Balance",
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _insightCard(String img, String title) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: [
              Colors.black.withValues(alpha: 0.55),
              Colors.black.withValues(alpha: 0.15),
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        alignment: Alignment.bottomLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.3,
          ),
        ),
      ),
    );
  }
}
