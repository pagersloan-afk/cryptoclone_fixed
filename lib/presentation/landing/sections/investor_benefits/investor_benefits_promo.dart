import 'package:flutter/material.dart';

class InvestorBenefitsPromoSection extends StatelessWidget {
  const InvestorBenefitsPromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      width: double.infinity,
      color: const Color(0xFFF4F4F4),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: isMobile ? 24 : 40,
      ),
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: isMobile
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                "assets/images/investor-benefits-promo.png",
                width: double.infinity,
                height: isMobile ? 160 : 220,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // TITLE
            Text(
              "Investor Membership Benefits",
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: isMobile ? 18 : 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            // DESCRIPTION
            Text(
              "Unlock preferred lending rates, priority underwriting, higher borrowing limits, and exclusive credit facilities designed for Investor Members.",
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: isMobile ? 13 : 15,
                color: Colors.black87,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 20),

            // CTA BUTTON
            SizedBox(
              width: isMobile ? double.infinity : null,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/investor-benefits');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC4001D),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 20 : 32,
                    vertical: isMobile ? 12 : 16,
                  ),
                ),
                child: const Text(
                  "Explore Investor Benefits",
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
