import 'package:flutter/material.dart';

class InvestingFeaturesSection extends StatelessWidget {
  const InvestingFeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final features = [
      {
        "img": "assets/images/portfolio-management.jpg",
        "title": "Expert Portfolio Management",
        "desc": "Professionally managed funds tailored to your goals.",
      },
      {
        "img": "assets/images/automation.jpg",
        "title": "Smart Automation",
        "desc": "Auto‑invest, rebalance, and grow effortlessly.",
      },
      {
        "img": "assets/images/transparent-fees.jpg",
        "title": "Transparent Fees",
        "desc": "No hidden charges. Clear, predictable pricing.",
      },
    ];

    return Container(
      color: const Color(0xFFF4FDF8),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: features.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isMobile ? 1 : 3,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,

          // 🔥 LOWER aspect ratio = shorter cards
          childAspectRatio: isMobile ? 1.1 : 1.25,
        ),
        itemBuilder: (context, index) {
          final item = features[index];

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
            padding: const EdgeInsets.all(14), // tighter padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔥 Equal image height, no stretching
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      item["img"] as String,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Text(
                  item["title"] as String,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 14 : 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),

                // 🔥 Reduced spacing under description
                Text(
                  item["desc"] as String,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 12 : 13,
                    color: Colors.black87,
                    height: 1.3,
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
