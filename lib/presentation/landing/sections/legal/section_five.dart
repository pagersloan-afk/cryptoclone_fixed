import 'package:flutter/material.dart';

class LegalSectionDisclosures extends StatelessWidget {
  const LegalSectionDisclosures({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Legal Disclosures",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC20000),
            ),
          ),
          SizedBox(height: 12),
          Text("• ESIGN Consent – Governs the use of electronic records"),
          Text("• Terms of Use – Governs the use of our website"),
          Text(
            "• Online Access Agreement – Governs use of our online platforms",
          ),
        ],
      ),
    );
  }
}
