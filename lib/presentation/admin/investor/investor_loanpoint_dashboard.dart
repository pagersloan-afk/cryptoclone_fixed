import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../admin_shell.dart';

class AdminInvestorLoanPointDashboard extends StatelessWidget {
  final String investorId;

  const AdminInvestorLoanPointDashboard({super.key, required this.investorId});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('Investors')
            .doc(investorId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>?;

          if (data == null) {
            return const Center(
              child: Text(
                'Investor not found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          // ⭐ APPLY ADMIN OVERRIDE LOGIC
          final eligibilityScore = data['adminOverride'] == true
              ? (data['overrideEligibilityScore'] ??
                    data['eligibilityScore'] ??
                    0)
              : (data['eligibilityScore'] ?? 0);

          final maxLoanEligible = data['adminOverride'] == true
              ? (data['overrideMaxLoanEligible'] ??
                    data['maxLoanEligible'] ??
                    0)
              : (data['maxLoanEligible'] ?? 0);

          final apy = data['adminOverride'] == true
              ? (data['overrideApy'] ?? data['apy'] ?? 0.0)
              : (data['apy'] ?? 0.0);

          final breakdown = Map<String, dynamic>.from(
            data['eligibilityBreakdown'] ?? {},
          );

          final repaymentPlan = Map<String, dynamic>.from(
            data['repaymentPlan'] ?? {},
          );

          return ListView(
            children: [
              _StatCard(
                title: 'Eligibility Score',
                value: '$eligibilityScore / 100',
              ),
              _StatCard(
                title: 'Max Loan Eligible',
                value: '\$${maxLoanEligible.toString()}',
              ),
              _StatCard(title: 'APY', value: '${apy.toString()}%'),

              const SizedBox(height: 20),
              const Text(
                'Breakdown',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              ...breakdown.entries.map(
                (e) => ListTile(
                  title: Text(
                    e.key,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: Text(
                    e.value.toString(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              const Text(
                'Repayment Plan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              _RepaymentRow(
                label: 'Monthly Payment',
                value: '\$${(repaymentPlan['monthlyPayment'] ?? 0).toString()}',
              ),
              _RepaymentRow(
                label: 'Total Interest',
                value: '\$${(repaymentPlan['totalInterest'] ?? 0).toString()}',
              ),
              _RepaymentRow(
                label: 'Total Paid',
                value: '\$${(repaymentPlan['totalPaid'] ?? 0).toString()}',
              ),
              _RepaymentRow(
                label: 'Months',
                value: (repaymentPlan['months'] ?? 0).toString(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1A1A1A),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(color: Colors.white70)),
        trailing: Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _RepaymentRow extends StatelessWidget {
  final String label;
  final String value;

  const _RepaymentRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      trailing: Text(value, style: const TextStyle(color: Colors.white)),
    );
  }
}
