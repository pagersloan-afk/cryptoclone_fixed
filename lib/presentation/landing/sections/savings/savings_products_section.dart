import 'package:flutter/material.dart';

class SavingsProductsSection extends StatelessWidget {
  const SavingsProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final products = [
      {
        "img": "assets/images/high-yield.jpg",
        "title": "High‑Yield Savings",
        "desc": "Earn competitive rates with flexible access to your funds.",
        "accent": Color(0xFF6A1B9A),
      },
      {
        "img": "assets/images/cd-ladder.jpg",
        "title": "CD Laddering",
        "desc": "Build predictable returns with staggered maturity dates.",
        "accent": Color(0xFFC20000),
      },
      {
        "img": "assets/images/fixed-cd.jpg",
        "title": "Fixed‑Rate CDs",
        "desc": "Lock in a guaranteed rate for a set term.",
        "accent": Color(0xFF00704A),
      },
    ];

    return Container(
      color: const Color(0xFFF7F7F7),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: Column(
        children: [
          Text(
            "Savings & CD Options",
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: isMobile ? 20 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 24),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 3,
              crossAxisSpacing: isMobile ? 12 : 20,
              mainAxisSpacing: isMobile ? 16 : 20,
              childAspectRatio: isMobile ? 0.95 : 0.88,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final card = products[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border(
                    top: BorderSide(color: card["accent"] as Color, width: 4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          card["img"] as String,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      card["title"] as String,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: isMobile ? 14 : 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      card["desc"] as String,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: isMobile ? 12 : 13,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
