import 'package:flutter/material.dart';

class DealCardsSectionSix extends StatelessWidget {
  const DealCardsSectionSix({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: const [
        DealCard(
          title: "DOW 11.22.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-11-22-24.jpg",
        ),
        DealCard(
          title: "DOW 11.08.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-11-08-24.jpg",
        ),
        DealCard(
          title: "DOW 11.01.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-11-01-24.jpg",
        ),
        DealCard(
          title: "DOW 10.18.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-10-18-24.jpg",
        ),
        DealCard(
          title: "DOW 09.27.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-09-27-24.jpg",
        ),
        DealCard(
          title: "DOW 09.20.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-09-20-24.jpg",
        ),
        DealCard(
          title: "DOW 09.06.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-09-06-24.jpg",
        ),
        DealCard(
          title: "DOW 08.30.24",
          type: "\$450,000 Bridge Loan",
          details:
              "Short-term bridge loan. Closed in 5 days. Flexible terms for strategic acquisition.",
          imageAsset: "assets/images/deals/DOW-08-30-24.jpg",
        ),
      ],
    );
  }
}

class DealCard extends StatelessWidget {
  final String title;
  final String type;
  final String details;
  final String imageAsset;

  const DealCard({
    super.key,
    required this.title,
    required this.type,
    required this.details,
    required this.imageAsset,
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
            child: Image.asset(imageAsset, fit: BoxFit.cover),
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
