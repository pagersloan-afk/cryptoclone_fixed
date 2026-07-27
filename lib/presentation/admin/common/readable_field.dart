import 'package:flutter/material.dart';

class ReadableField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const ReadableField({
    super.key,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration:
          const InputDecoration(
            filled: true,
            fillColor: Color(0xFF1A1A1A),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white54),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white54),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.deepPurple, width: 2),
            ),
          ).copyWith(
            labelText: label,
            labelStyle: const TextStyle(color: Colors.white),
          ),
    );
  }
}
