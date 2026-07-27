import 'package:flutter/material.dart';

class InvestmentStatusChip extends StatelessWidget {
  final String status;

  const InvestmentStatusChip({super.key, required this.status});

  Color get _color {
    switch (status) {
      case "active":
        return Colors.tealAccent;
      case "completed":
        return Colors.greenAccent;
      case "pending":
        return Colors.orangeAccent;
      case "cancelled":
        return Colors.redAccent;
      default:
        return Colors.white54;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _color.withOpacity(0.6)),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: _color,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
