import 'package:flutter/material.dart';

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // card-background-white
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "DSCR Loan FAQs",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC20000), // ps-mid-page-title
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // FAQ Items
          const FaqItem(
            question: "What is DSCR?",
            answer:
                "DSCR stands for Debt Service Coverage Ratio. It compares rental income to loan payments.",
          ),
          const FaqItem(
            question: "Do I need personal income docs?",
            answer:
                "No. DSCR loans are based on property cash flow, not personal income.",
          ),
          const FaqItem(
            question: "Can I use this for short-term rentals?",
            answer:
                "Yes. DSCR loans can be used for Airbnb, VRBO, and other short-term rental properties.",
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
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 8),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Text(
        question,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      children: [
        Text(
          answer,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}
