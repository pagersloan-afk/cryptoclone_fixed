import 'package:flutter/material.dart';

class CheckingProductsSection extends StatelessWidget {
  const CheckingProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final products = [
      {
        "img": "assets/images/everyday-checking.jpg",
        "title": "Everyday Checking",
        "desc": "A simple, reliable account for daily spending.",
      },
      {
        "img": "assets/images/premium-checking.jpg",
        "title": "Premium Checking",
        "desc": "Enjoy added benefits, rewards, and higher limits.",
      },
      {
        "img": "assets/images/student-checking.jpg",
        "title": "Student Checking",
        "desc": "Flexible banking designed for students and young adults.",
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
        itemCount: products.length,
        itemBuilder: (context, index) {
          final card = products[index];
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
              ],
            ),
          );
        },
      ),
    );
  }
}
