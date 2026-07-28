import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/investments_card.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/transactions_card.dart';

class DashboardActivityRow extends StatelessWidget {
  final List<dynamic> investments;
  final List<dynamic> transactions;
  final bool isMobile;
  final Map<String, dynamic> investor; // ⭐ ADD THIS

  const DashboardActivityRow({
    super.key,
    required this.investments,
    required this.transactions,
    required this.isMobile,
    required this.investor, // ⭐ ADD THIS
  });

  @override
  Widget build(BuildContext context) {
    // ⭐ Cast to correct type
    final investmentsTyped = investments.cast<Map<String, dynamic>>();
    final transactionsTyped = transactions.cast<Map<String, dynamic>>();

    if (isMobile) {
      return Column(
        children: [
          InvestmentsCard(
            investments: investmentsTyped,
            investorId: investor["uid"], // ⭐ PASS INVESTOR ID
          ),
          const SizedBox(height: 16),
          TransactionsCard(transactions: transactionsTyped),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: InvestmentsCard(
            investments: investmentsTyped,
            investorId: investor["uid"], // ⭐ PASS INVESTOR ID
          ),
        ),
        const SizedBox(width: 16),
        Expanded(child: TransactionsCard(transactions: transactionsTyped)),
      ],
    );
  }
}
