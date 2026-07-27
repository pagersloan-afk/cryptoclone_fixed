import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ModifyLoanScreen extends StatefulWidget {
  final Map<String, dynamic> investor;
  final String loanId;
  final Map<String, dynamic> loan;

  const ModifyLoanScreen({
    super.key,
    required this.investor,
    required this.loanId,
    required this.loan,
  });

  @override
  State<ModifyLoanScreen> createState() => _ModifyLoanScreenState();
}

class _ModifyLoanScreenState extends State<ModifyLoanScreen> {
  final amountController = TextEditingController();
  final apyController = TextEditingController();

  int termMonths = 12;
  String repaymentType = "amortized";

  bool loading = false;

  Future<void> submitModification() async {
    final amount = double.tryParse(amountController.text) ?? 0;
    final apy = double.tryParse(apyController.text) ?? 0;

    if (amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Enter a valid amount")));
      return;
    }

    setState(() => loading = true);

    await FirebaseFirestore.instance
        .collection("Loans")
        .doc(widget.loanId)
        .update({
          "negotiationStatus": "pending",
          "proposedAmount": amount,
          "proposedTermMonths": termMonths,
          "proposedRepaymentType": repaymentType,
          "proposedApy": apy,
          "updatedAt": FieldValue.serverTimestamp(),
        });

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Modification request submitted")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Modify Loan Request",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text("New Amount", style: TextStyle(color: Colors.white70)),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "Enter new amount",
                hintStyle: TextStyle(color: Colors.white38),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white24),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.tealAccent),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text("New APY (%)", style: TextStyle(color: Colors.white70)),
            TextField(
              controller: apyController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: "Enter APY",
                hintStyle: TextStyle(color: Colors.white38),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white24),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.tealAccent),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "New Term (Months)",
              style: TextStyle(color: Colors.white70),
            ),
            DropdownButton<int>(
              value: termMonths,
              dropdownColor: const Color(0xFF1A1A1A),
              style: const TextStyle(color: Colors.white),
              items: const [
                DropdownMenuItem(value: 12, child: Text("12 Months")),
                DropdownMenuItem(value: 24, child: Text("24 Months")),
                DropdownMenuItem(value: 36, child: Text("36 Months")),
                DropdownMenuItem(value: 48, child: Text("48 Months")),
                DropdownMenuItem(value: 60, child: Text("60 Months")),
              ],
              onChanged: (v) => setState(() => termMonths = v!),
            ),

            const SizedBox(height: 20),

            const Text(
              "Repayment Type",
              style: TextStyle(color: Colors.white70),
            ),
            DropdownButton<String>(
              value: repaymentType,
              dropdownColor: const Color(0xFF1A1A1A),
              style: const TextStyle(color: Colors.white),
              items: const [
                DropdownMenuItem(value: "amortized", child: Text("Amortized")),
                DropdownMenuItem(
                  value: "interest_only",
                  child: Text("Interest Only"),
                ),
                DropdownMenuItem(
                  value: "balloon",
                  child: Text("Balloon Payment"),
                ),
                DropdownMenuItem(
                  value: "fixed_principal",
                  child: Text("Fixed Principal"),
                ),
              ],
              onChanged: (v) => setState(() => repaymentType = v!),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: loading ? null : submitModification,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: loading
                  ? const CircularProgressIndicator(color: Colors.black)
                  : const Text(
                      "Submit Modification",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
