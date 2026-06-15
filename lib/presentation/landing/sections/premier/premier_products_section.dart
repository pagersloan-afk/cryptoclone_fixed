import 'package:flutter/material.dart';

class PremierProductsSection extends StatelessWidget {
  const PremierProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      color: const Color(0xFFF7F7F7),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Premier Banking Benefits",
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: isMobile ? 20 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 24),

          // Featured card
          _featuredCard(),

          const SizedBox(height: 32),

          // Supporting cards
          isMobile
              ? Column(
                  children: [
                    _supportCard(
                      "Dedicated Premier Banker",
                      "Personalized support for your financial goals.",
                      "assets/images/premier-banker.jpg",
                    ),
                    const SizedBox(height: 20),
                    _supportCard(
                      "Exclusive Rates & Rewards",
                      "Preferential pricing on loans, savings, and credit.",
                      "assets/images/premier-rates.jpg",
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: _supportCard(
                        "Dedicated Premier Banker",
                        "Personalized support for your financial goals.",
                        "assets/images/premier-banker.jpg",
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _supportCard(
                        "Exclusive Rates & Rewards",
                        "Preferential pricing on loans, savings, and credit.",
                        "assets/images/premier-rates.jpg",
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _featuredCard() {
    return Container(
      height: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: const DecorationImage(
          image: AssetImage("assets/images/premier-feature.jpg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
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
        child: const Text(
          "Tailored financial strategies for every stage of life",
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

  Widget _supportCard(String title, String desc, String img) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              img,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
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
