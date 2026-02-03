import 'package:flutter/material.dart';

class EntertainmentProcessSection extends StatelessWidget {
  const EntertainmentProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      constraints: const BoxConstraints(maxWidth: 1100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Our Financing Process",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30),
          _ProcessStep(
            number: "01",
            title: "Submit Project Details",
            description:
                "Provide your film, event, or entertainment project information for review.",
          ),
          _ProcessStep(
            number: "02",
            title: "Underwriting & Review",
            description:
                "Our team evaluates budgets, projections, collateral, and distribution plans.",
          ),
          _ProcessStep(
            number: "03",
            title: "Letter of Intent (LOI)",
            description:
                "We issue a formal LOI outlining terms, structure, and closing requirements.",
          ),
          _ProcessStep(
            number: "04",
            title: "Escrow & Funding",
            description:
                "Once escrow is opened and conditions are met, funds are released.",
          ),
        ],
      ),
    );
  }
}

class _ProcessStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _ProcessStep({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
