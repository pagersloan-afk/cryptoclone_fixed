import 'package:flutter/material.dart';

class LegalSectionSecurity extends StatelessWidget {
  const LegalSectionSecurity({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Security Tips",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC20000),
            ),
          ),
          SizedBox(height: 12),
          Text("• Use strong, unique passwords for your accounts"),
          Text("• Be cautious of phishing emails and suspicious links"),
          Text("• Enable two-factor authentication where available"),
        ],
      ),
    );
  }
}
