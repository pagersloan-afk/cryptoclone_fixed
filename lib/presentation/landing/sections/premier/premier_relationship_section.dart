import 'package:flutter/material.dart';

class PremierRelationshipSection extends StatelessWidget {
  const PremierRelationshipSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      color: const Color(0xFFF4FDF8),
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                "assets/images/premier-relationship.jpg",
                height: isMobile ? 200 : 260,
                fit: BoxFit.cover,
              ),
            ),
          ),
          if (!isMobile) const SizedBox(width: 40),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: isMobile ? 20 : 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "A dedicated relationship that grows with you",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Your Premier Banker works closely with you to understand your goals, provide personalized guidance, and help you navigate every financial milestone.",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
