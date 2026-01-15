import 'package:flutter/material.dart';

class LegalSectionCookies extends StatelessWidget {
  const LegalSectionCookies({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Cookie Policy",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC20000),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "We use cookies to enhance your experience, analyze traffic, and personalize content. "
            "You can manage your preferences in your browser settings.",
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
