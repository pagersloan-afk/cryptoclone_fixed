import 'package:flutter/material.dart';

class DealCardsSectionTwo extends StatelessWidget {
  const DealCardsSectionTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: const [
        DealCard(
          title: "DOW 5.23.25",
          type: "\$357,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-5.23.25.webp",
        ),
        DealCard(
          title: "DOW 5.16.25",
          type: "\$358,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-5.16.25.webp",
        ),
        DealCard(
          title: "DOW 5.10.25",
          type: "\$356,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-5.10.25.webp",
        ),
        DealCard(
          title: "DOW 5.4.25",
          type: "\$357,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-5.4.25.webp",
        ),
        DealCard(
          title: "DOW 4.25.25",
          type: "\$355,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageUrl: "assets/images/deals/REF-DOW-4.25.25.webp",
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
