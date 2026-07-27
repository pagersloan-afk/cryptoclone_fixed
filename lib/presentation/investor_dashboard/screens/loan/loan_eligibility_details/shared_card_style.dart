import 'package:flutter/material.dart';

BoxDecoration cardStyle() {
  return BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xFF0A0F29), Color(0xFF0D122F)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.tealAccent.withOpacity(0.15),
        blurRadius: 20,
        offset: const Offset(0, 6),
      ),
    ],
  );
}
