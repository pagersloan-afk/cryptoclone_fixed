import 'package:flutter/material.dart';

class SavingsResourcesSection extends StatelessWidget {
  const SavingsResourcesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final resources = [
      {
        "img": "assets/images/fraud-savings.jpg",
        "title": "Protecting Your Savings",
        "desc":
            "Learn how to safeguard your accounts from fraud and unauthorized access.",
        "button": "Learn more",
      },
      {
        "img": "assets/images/tools-savings.jpg",
        "title": "Financial Tools & Calculators",
        "desc":
            "Use our calculators to estimate growth, compare CD terms, and plan ahead.",
        "button": "Explore tools",
      },
    ];

    return Container(
      color: const Color(0xFFF4FDF8),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: resources.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isMobile ? 1 : 2, // 2 columns on desktop
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,

          // Controls card height — tuned for perfect proportions
          childAspectRatio: isMobile ? 0.95 : 1.15,
        ),
        itemBuilder: (context, index) {
          final item = resources[index];

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Equal image height
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      item["img"] as String,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                  item["title"] as String,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 14 : 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),

                Text(
                  item["desc"] as String,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 12 : 13,
                    color: Colors.black87,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00704A),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, isMobile ? 36 : 40),
                    ),
                    child: Text(
                      item["button"] as String,
                      style: TextStyle(
                        fontSize: isMobile ? 13 : 14,
                        fontWeight: FontWeight.bold,
                      ),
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
