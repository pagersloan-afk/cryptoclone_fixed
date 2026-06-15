import 'package:flutter/material.dart';

class FixFlipHeroBanner extends StatelessWidget {
  const FixFlipHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return SizedBox(
      height: isMobile ? 400 : 600, // shrink height on mobile
      width: double.infinity,
      child: Stack(
        children: [
          // Background image
          Image.asset(
            'assets/images/fix-flip-hero.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: isMobile ? 400 : 600,
          ),

          // Overlay card
          Positioned(
            bottom: isMobile ? 20 : 40,
            left: isMobile ? 12 : 20,
            right: isMobile ? 12 : null, // allow card to shrink on mobile
            child: Container(
              width: isMobile ? double.infinity : 480,
              padding: EdgeInsets.all(isMobile ? 16 : 24),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  Text(
                    "Up to 90% Purchase. 100% Renovation.",
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Fast closing. No prepayment penalty. Just pure momentum.",
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      color: Colors.black87,
                    ),
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC20000),
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 20 : 24,
                          vertical: isMobile ? 10 : 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/apply');
                      },
                      child: Text(
                        "Apply Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isMobile ? 12 : 14,
                        ),
                      ),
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
