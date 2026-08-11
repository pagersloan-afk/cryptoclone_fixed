import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LegalSectionDisclosures extends StatelessWidget {
  const LegalSectionDisclosures({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          padding: const EdgeInsets.all(24),

          // ⭐ Premium gradient pattern
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [
                Color(0xFFF7F3F3), // soft institutional cream
                Color(0xFFEDE9E9), // muted compliance grey
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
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
                "Legal Disclosures",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC20000),
                ),
              ),
              SizedBox(height: 16),

              Text(
                "• ESIGN Consent – Governs the use of electronic records",
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
              SizedBox(height: 6),

              Text(
                "• Terms of Use – Governs the use of our website",
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
              SizedBox(height: 6),

              Text(
                "• Online Access Agreement – Governs use of our online platforms",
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
