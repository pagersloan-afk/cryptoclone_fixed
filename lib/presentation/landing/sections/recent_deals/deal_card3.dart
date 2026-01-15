import 'package:flutter/material.dart';

class DealCardsSectionThree extends StatelessWidget {
  const DealCardsSectionThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: const [
        DealCard(
          title: "DOW 4.19.25",
          type: "\$912,000 Bridge Loan",
          details:
              "Short-term bridge financing. Closed in 5 days. High-leverage structure for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-4.19.25.webp",
        ),
        DealCard(
          title: "DOW 4.11.25",
          type: "\$1,068,000 Bridge Loan",
          details:
              "High-value bridge loan. Closed in 5 days. Structured for rapid acquisition and repositioning.",
          imageUrl: "assets/images/deals/REF-DOW-4.11.25.webp",
        ),
        DealCard(
          title: "DOW 3.25.25",
          type: "\$774,000 Bridge Loan",
          details:
              "Short-term bridge financing. Closed in 5 days. Structured for rapid acquisition and repositioning.",
          imageUrl: "assets/images/deals/REF-DOW-3.25.25.webp",
        ),
        DealCard(
          title: "DOW 3.16.25",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-3.16.25.jpg",
        ),
        DealCard(
          title: "DOW 3.8.25",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-3.8.25-1.jpg",
        ),
      ],
    );
  }
}

class DealCard extends StatelessWidget {
  final String title;
  final String type;
  final String details;
  final String imageUrl;

  const DealCard({
    super.key,
    required this.title,
    required this.type,
    required this.details,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.broken_image,
                  size: 48,
                  color: Colors.grey,
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            type,
            style: const TextStyle(fontSize: 14, color: Color(0xFFB31B1B)),
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              // TODO: hook up popup or navigation
            },
            child: const Text(
              "View More >",
              style: TextStyle(
                color: Color(0xFFB31B1B),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
