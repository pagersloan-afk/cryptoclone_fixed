import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/loan/modify_loan_screen.dart';
import 'package:flutter/material.dart';

class LoanApprovedCard extends StatelessWidget {
  final Map<String, dynamic> investor;
  final String loanId;
  final Map<String, dynamic> loan;

  const LoanApprovedCard({
    super.key,
    required this.investor,
    required this.loanId,
    required this.loan,
  });

  Future<void> acceptLoan(BuildContext context) async {
    await FirebaseFirestore.instance.collection("Loans").doc(loanId).update({
      "status": "active",
      "negotiationStatus": "accepted",
      "updatedAt": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Loan accepted")));
  }

  Future<void> rejectLoan(BuildContext context) async {
    await FirebaseFirestore.instance.collection("Loans").doc(loanId).update({
      "status": "cancelled",
      "negotiationStatus": "rejected",
      "updatedAt": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Loan rejected")));
  }

  @override
  Widget build(BuildContext context) {
    final approvedAmount = loan["approvedAmount"] ?? loan["requestedAmount"];
    final term = loan["approvedTermMonths"] ?? loan["requestedTermMonths"];
    final apy = loan["approvedApy"] ?? loan["requestedApy"];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F24),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Loan Approved — Awaiting Your Decision",
            style: TextStyle(
              color: Colors.tealAccent,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          Text(
            "Approved Amount: \$${approvedAmount.toStringAsFixed(2)}",
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          Text(
            "Term: $term months",
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          Text(
            "APY: ${apy.toString()}%",
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => acceptLoan(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Accept Loan",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => rejectLoan(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    "Reject Loan",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ModifyLoanScreen(
                    investor: investor,
                    loanId: loanId,
                    loan: loan,
                  ),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.tealAccent),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text(
              "Request Modification",
              style: TextStyle(color: Colors.tealAccent),
            ),
          ),
        ],
      ),
    );
  }
}
