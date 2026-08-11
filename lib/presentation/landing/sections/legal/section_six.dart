import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LegalSectionCookies extends StatelessWidget {
  const LegalSectionCookies({super.key});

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
                "Cookie Policy",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC20000),
                ),
              ),
              SizedBox(height: 16),

              Text(
                "We use cookies to enhance your experience, analyze traffic, and personalize content. "
                "You can manage your preferences in your browser settings.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.4,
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
