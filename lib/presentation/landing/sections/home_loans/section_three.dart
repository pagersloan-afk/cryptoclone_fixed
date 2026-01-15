import 'package:flutter/material.dart';

/// ❓ Home Loans FAQ Section
class HomeLoansFaqSection extends StatelessWidget {
  const HomeLoansFaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // card-background-white
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Home Loans FAQs",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB31B1B), // ps-mid-page-title
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // FAQ Items
          const FaqItem(
            question: "How much home can I afford?",
            answer:
                "Start with 25% of your gross monthly income. Use our calculator to refine.",
          ),
          const FaqItem(
            question: "What does a lender review?",
            answer: "Credit score, debt-to-income ratio, and savings history.",
          ),
          const FaqItem(
            question: "Minimum down payments?",
            answer: "Conventional: 3%, FHA: 3.5%, VA: up to 100% financing.",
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
      trailing: const Icon(Icons.expand_more, color: Colors.black54),
      children: [
        Text(
          answer,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}
