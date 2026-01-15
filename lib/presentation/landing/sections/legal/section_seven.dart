import 'package:flutter/material.dart';

class LegalSectionBusiness extends StatelessWidget {
  const LegalSectionBusiness({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Investors Group of East Gate LLC",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text("2972 Nostrand Ave, Brooklyn, NY 11229"),
            Text("PO Box 1612, Southampton, NY 11969"),
            Text("Mobile: (917) 336-2521"),
            Text("Email: info@igeginvestments.com"),
            SizedBox(height: 8),
            Text(
              "View Business License: newyorkbusinessgo.com/company/5130181",
              style: TextStyle(
                color: Color(0xFFC20000), // highlight link color
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
