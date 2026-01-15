import 'package:flutter/material.dart';

class BusinessResourcesSection extends StatelessWidget {
  const BusinessResourcesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    final resources = [
      {
        "img": "assets/images/fraud-protection.jpg",
        "title": "Fraud protection for businesses",
        "desc":
            "Learn how to safeguard your business accounts from scams and cyber threats.",
        "button": "Protect your business",
      },
      {
        "img": "assets/images/business-tools.jpg",
        "title": "Business tools & resources",
        "desc":
            "Access guides, templates, and financial tools to help you operate efficiently.",
        "button": "Explore tools",
      },
    ];

    return Container(
      color: const Color(0xFFF4FDF8),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: Column(
        children: resources.map((item) {
          return Container(
            margin: EdgeInsets.only(bottom: isMobile ? 20 : 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(item["img"]!, fit: BoxFit.cover),
                const SizedBox(height: 12),
                Text(
                  item["title"]!,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: isMobile ? 14 : 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item["desc"]!,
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
                    item["button"]!,
                    style: TextStyle(
                      fontSize: isMobile ? 13 : 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
