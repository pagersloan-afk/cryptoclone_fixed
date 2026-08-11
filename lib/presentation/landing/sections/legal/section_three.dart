import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LegalSectionSecurity extends StatelessWidget {
  const LegalSectionSecurity({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Security Tips",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC20000),
                ),
              ),
              SizedBox(height: 16),

              Text(
                "• Use strong, unique passwords for your accounts",
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
              SizedBox(height: 6),

              Text(
                "• Be cautious of phishing emails and suspicious links",
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
              SizedBox(height: 6),

              Text(
                "• Enable two-factor authentication where available",
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
            ],
          ),
        )
        // ⭐ Luxury fade + upward drift animation
        .animate()
        .fade(duration: 600.ms)
        .moveY(begin: 20, end: 0, curve: Curves.easeOutQuad);
  }
}
