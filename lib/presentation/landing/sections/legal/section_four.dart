import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LegalSectionFraud extends StatelessWidget {
  const LegalSectionFraud({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ⭐ LEFT SIDE — TEXT
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Reporting Fraud",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFC20000),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "If you suspect unauthorized activity, contact us immediately at "
                      "(917) 336-2521 or info@igegvault.com.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 20),

              // ⭐ RIGHT SIDE — IMAGE (normal size, stands out)
              if (!isMobile)
                Expanded(
                  flex: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      "assets/images/fraud-alert.png", // ⭐ your local image
                      fit: BoxFit.cover,
                      height: 140,
                    ),
                  ),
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
