import 'package:flutter/material.dart';

class LegalSectionFraud extends StatelessWidget {
  const LegalSectionFraud({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Reporting Fraud",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC20000),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "If you suspect unauthorized activity, contact us immediately at (917) 336-2521 "
            "or info@igeginvestments.com.",
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
