import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/widgets/expandable_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RepaymentSimulationSection extends StatelessWidget {
  final String investorId;
  final NumberFormat currency;

  const RepaymentSimulationSection({
    super.key,
    required this.investorId,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('Loans')
          .where('investorId', isEqualTo: investorId)
          .where('status', isEqualTo: 'active')
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final loans = snapshot.data!.docs;

        if (loans.isNotEmpty) {
          final loan = loans.first.data() as Map<String, dynamic>;
          return _activeRepayment(loan);
        }

        return _eligibilitySimulation();
      },
    );
  }

  Widget _activeRepayment(Map<String, dynamic> loan) {
    return ExpandableCard(
      title: "Active Loan Repayment",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Monthly Payment: ${currency.format(loan['monthlyPayment'])}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Total Interest: ${currency.format(loan['totalInterest'])}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Total Paid: ${currency.format(loan['totalPaid'])}",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Remaining Balance: ${currency.format(loan['remainingBalance'])}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _eligibilitySimulation() {
    return ExpandableCard(
      title: "Repayment Simulation",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "No active loan — showing eligibility simulation",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
