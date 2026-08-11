import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class LegalSectionBusiness extends StatelessWidget {
  const LegalSectionBusiness({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          padding: const EdgeInsets.all(24),

          // ⭐ Premium gradient background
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
            children: [
              const Text(
                "Investors Solution LLC",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              const Text("2972 Nostrand Ave, Brooklyn, NY 11229"),
              const Text("PO Box 1612, Southampton, NY 11969"),
              const Text("Mobile: (917) 336-2521"),
              const Text("Email: info@igegvault.com"),

              const SizedBox(height: 16),

              // ⭐ Upgraded clickable link
              GestureDetector(
                onTap: () {
                  launchUrl(
                    Uri.parse(
                      "https://www.newyorkbusinessgo.com/company/4204282/",
                    ),
                    mode: LaunchMode.externalApplication,
                  );
                },
                child: const Text(
                  "Verify Business Registration",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFC20000),
                    decoration: TextDecoration.underline,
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
