import 'package:flutter/material.dart';

class LegalSectionPrivacy extends StatelessWidget {
  const LegalSectionPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Privacy Policy",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC20000),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "We are committed to protecting your personal information. "
            "You can request access to your data or ask us to delete certain information "
            "by contacting info@igeginvestments.com.",
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
