import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../admin_shell.dart';
import '../common/readable_field.dart';

class AdminLoanNegotiationReview extends StatefulWidget {
  final String loanId;

  const AdminLoanNegotiationReview({super.key, required this.loanId});

  @override
  State<AdminLoanNegotiationReview> createState() =>
      _AdminLoanNegotiationReviewState();
}

class _AdminLoanNegotiationReviewState
    extends State<AdminLoanNegotiationReview> {
  bool loading = true;
  Map<String, dynamic> loan = {};

  // Admin counter-offer controllers
  final counterAmountController = TextEditingController();
  final counterApyController = TextEditingController();
  int counterTermMonths = 12;
  String counterRepaymentType = "amortized";

  @override
  void initState() {
    super.initState();
    _loadLoan();
  }

  Future<void> _loadLoan() async {
    final doc = await FirebaseFirestore.instance
        .collection("Loans")
        .doc(widget.loanId)
        .get();

    loan = doc.data() ?? {};
    loading = false;
    setState(() {});
  }

  Future<void> _approveModification() async {
    await FirebaseFirestore.instance
        .collection("Loans")
        .doc(widget.loanId)
        .update({
          "approvedAmount": loan["proposedAmount"],
          "approvedTermMonths": loan["proposedTermMonths"],
          "approvedRepaymentType": loan["proposedRepaymentType"],
          "approvedApy": loan["proposedApy"],
          "negotiationStatus": "accepted",
          "status": "approved",
          "updatedAt": FieldValue.serverTimestamp(),
        });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Modification approved")));

    Navigator.pop(context);
  }

  Future<void> _rejectModification() async {
    await FirebaseFirestore.instance
        .collection("Loans")
        .doc(widget.loanId)
        .update({
          "negotiationStatus": "rejected",
          "status": "cancelled",
          "updatedAt": FieldValue.serverTimestamp(),
        });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Modification rejected")));

    Navigator.pop(context);
  }

  Future<void> _sendCounterOffer() async {
    final amount = double.tryParse(counterAmountController.text) ?? 0;
    final apy = double.tryParse(counterApyController.text) ?? 0;

    await FirebaseFirestore.instance
        .collection("Loans")
        .doc(widget.loanId)
        .update({
          "negotiationStatus": "counter",
          "counterOfferAmount": amount,
          "counterOfferTermMonths": counterTermMonths,
          "counterOfferRepaymentType": counterRepaymentType,
          "counterOfferApy": apy,
          "updatedAt": FieldValue.serverTimestamp(),
        });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Counter-offer sent")));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const AdminShell(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return AdminShell(
      child: ListView(
        children: [
          const Text(
            "Review Loan Modification Request",
            style: TextStyle(color: Colors.white, fontSize: 22),
          ),
          const SizedBox(height: 20),

          // Investor Proposed Changes
          const Text(
            "Investor Proposed Changes",
            style: TextStyle(color: Colors.tealAccent, fontSize: 18),
          ),
          const SizedBox(height: 12),

          _infoRow("Proposed Amount", "\$${loan['proposedAmount']}"),
          _infoRow("Proposed Term", "${loan['proposedTermMonths']} months"),
          _infoRow("Proposed Repayment Type", loan['proposedRepaymentType']),
          _infoRow("Proposed APY", "${loan['proposedApy']}%"),

          const SizedBox(height: 30),

          // Admin Actions
          ElevatedButton(
            onPressed: _approveModification,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.greenAccent,
              foregroundColor: Colors.black,
            ),
            child: const Text("Approve Modification"),
          ),
          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: _rejectModification,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            child: const Text("Reject Modification"),
          ),

          const SizedBox(height: 30),

          // Counter Offer Section
          const Text(
            "Send Counter-Offer",
            style: TextStyle(color: Colors.orangeAccent, fontSize: 18),
          ),
          const SizedBox(height: 12),

          ReadableField(
            controller: counterAmountController,
            label: "Counter Amount (USD)",
          ),
          const SizedBox(height: 16),

          ReadableField(
            controller: counterApyController,
            label: "Counter APY (%)",
          ),
          const SizedBox(height: 16),

          DropdownButton<int>(
            value: counterTermMonths,
            dropdownColor: const Color(0xFF1A1A1A),
            items: const [
              DropdownMenuItem(value: 12, child: Text("12 Months")),
              DropdownMenuItem(value: 24, child: Text("24 Months")),
              DropdownMenuItem(value: 36, child: Text("36 Months")),
              DropdownMenuItem(value: 48, child: Text("48 Months")),
              DropdownMenuItem(value: 60, child: Text("60 Months")),
            ],
            onChanged: (v) => setState(() => counterTermMonths = v!),
          ),
          const SizedBox(height: 16),

          DropdownButton<String>(
            value: counterRepaymentType,
            dropdownColor: const Color(0xFF1A1A1A),
            items: const [
              DropdownMenuItem(value: "amortized", child: Text("Amortized")),
              DropdownMenuItem(
                value: "interest_only",
                child: Text("Interest Only"),
              ),
              DropdownMenuItem(value: "balloon", child: Text("Balloon")),
              DropdownMenuItem(
                value: "fixed_principal",
                child: Text("Fixed Principal"),
              ),
            ],
            onChanged: (v) => setState(() => counterRepaymentType = v!),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: _sendCounterOffer,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
            child: const Text("Send Counter-Offer"),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white70)),
      trailing: Text(value, style: const TextStyle(color: Colors.white)),
    );
  }
}
