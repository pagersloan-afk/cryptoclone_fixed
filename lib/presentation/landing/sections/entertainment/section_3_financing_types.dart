import 'package:flutter/material.dart';

class EntertainmentFinancingTypesSection extends StatelessWidget {
  const EntertainmentFinancingTypesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      constraints: const BoxConstraints(maxWidth: 1100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Types of Financing",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),

          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: const [
              _FinancingCard(
                title: "Film Production Loans",
                description:
                    "Funding for feature films, documentaries, and episodic content.",
              ),
              _FinancingCard(
                title: "Event & Live Production",
                description:
                    "Capital for concerts, MMA events, festivals, and multi‑city tours.",
              ),
              _FinancingCard(
                title: "Studio Development",
                description:
                    "Financing for sound stages, production facilities, and media campuses.",
              ),
              _FinancingCard(
                title: "International Projects",
                description:
                    "Cross‑border financing for global entertainment ventures.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FinancingCard extends StatelessWidget {
  final String title;
  final String description;

  const _FinancingCard({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(description, style: const TextStyle(fontSize: 15, height: 1.5)),
        ],
      ),
    );
  }
}
