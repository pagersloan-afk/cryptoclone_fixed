import 'package:flutter/material.dart';

class SavingsInsightsSection extends StatelessWidget {
  const SavingsInsightsSection({super.key});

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
            "Insights & Guidance",
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: isMobile ? 20 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 24),

          // Layout: 1 large card + 2 small cards
          isMobile
              ? Column(
                  children: [
                    _largeInsightCard(),
                    const SizedBox(height: 20),
                    _smallInsightCard(
                      "Understanding CD Strategies",
                      "Learn how laddering and fixed‑rate CDs can help you balance liquidity and returns.",
                      "assets/images/cd-strategy.jpg",
                    ),
                    const SizedBox(height: 20),
                    _smallInsightCard(
                      "How to Build an Emergency Fund",
                      "Smart steps to create financial stability and peace of mind.",
                      "assets/images/emergency-fund.jpg",
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _largeInsightCard()),
                    const SizedBox(width: 20),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          _smallInsightCard(
                            "Understanding CD Strategies",
                            "Learn how laddering and fixed‑rate CDs can help you balance liquidity and returns.",
                            "assets/images/cd-strategy.jpg",
                          ),
                          const SizedBox(height: 20),
                          _smallInsightCard(
                            "How to Build an Emergency Fund",
                            "Smart steps to create financial stability and peace of mind.",
                            "assets/images/emergency-fund.jpg",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _largeInsightCard() {
    return Container(
      height: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: AssetImage("assets/images/savings-insight.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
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
        child: const Text(
          "How to maximize your savings in 2026",
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            height: 1.3,
          ),
        ),
      ),
    );
  }

  Widget _smallInsightCard(String title, String desc, String img) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.asset(
              img,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
