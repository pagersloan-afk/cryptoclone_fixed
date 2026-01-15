import 'package:flutter/material.dart';

/// ❓ Fix & Flip FAQ Section
class FixFlipFaqSection extends StatelessWidget {
  const FixFlipFaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 32 : 48,
        horizontal: isMobile ? 16 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Fix & Flip FAQs",
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFC20000),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 20 : 32),

          // FAQ Items
          const FaqItem(
            question: "How much can I borrow?",
            answer:
                "Loan amounts range from \$50K to \$20.5M, based on 70% ARV and your experience level.",
          ),
          const FaqItem(
            question: "Do I need experience?",
            answer:
                "Yes. You must have completed at least one flip, own a rental, or be a licensed contractor/realtor/appraiser.",
          ),
          const FaqItem(
            question: "How fast can I close?",
            answer:
                "Underwriting completes in 48 hours. You can close as soon as you're ready.",
          ),
        ],
      ),
    );
  }
}

class FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const FaqItem({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return ExpansionTile(
      tilePadding: EdgeInsets.symmetric(horizontal: isMobile ? 4 : 8),
      childrenPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 16,
        vertical: isMobile ? 6 : 8,
      ),
      title: Text(
        question,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: isMobile ? 14 : 16,
        ),
      ),
      children: [
        Text(
          answer,
          style: TextStyle(
            fontSize: isMobile ? 12 : 14,
            color: const Color.fromARGB(221, 3, 3, 3),
          ),
        ),
      ],
    );
  }
}
