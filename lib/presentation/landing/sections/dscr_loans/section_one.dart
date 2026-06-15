import 'package:flutter/material.dart';

class DscrHeroBannerSection extends StatelessWidget {
  const DscrHeroBannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 900;

    return SizedBox(
      height: isMobile ? 400 : 600,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset('assets/images/dscr-hero.jpg', fit: BoxFit.cover),

          // Overlay card
          Positioned(
            bottom: isMobile ? 20 : 40,
            left: isMobile ? 12 : 20,
            right: isMobile ? 12 : null,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                // full width on mobile, fixed on desktop
                maxWidth: isMobile ? double.infinity : 480,
              ),
              child: Container(
                padding: EdgeInsets.all(isMobile ? 20 : 32),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: isMobile
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "DSCR Loans Built for Momentum",
                      style: TextStyle(
                        fontSize: isMobile ? 18 : 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Up to 80% LTV. No income docs. Just cash flow and speed.",
                      style: TextStyle(
                        fontSize: isMobile ? 12 : 14,
                        color: Colors.black87,
                      ),
                      textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: isMobile
                          ? Alignment.center
                          : Alignment.centerLeft,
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
          ),
        ],
      ),
    );
  }
}
