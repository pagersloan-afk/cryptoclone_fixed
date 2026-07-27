import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class LoanRequestScreen extends StatefulWidget {
  final String investorId;

  const LoanRequestScreen({super.key, required this.investorId});

  @override
  State<LoanRequestScreen> createState() => _LoanRequestScreenState();
}

class _LoanRequestScreenState extends State<LoanRequestScreen> {
  final amountController = TextEditingController();
  final reasonController = TextEditingController();

  String repaymentType = "amortized";
  int termMonths = 12;

  bool loading = false;

  Future<void> submitRequest() async {
    final amount = double.tryParse(amountController.text) ?? 0;

    if (amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Enter a valid amount")));
      return;
    }

    setState(() => loading = true);

    final ref = FirebaseFirestore.instance.collection("Loans").doc();

    await ref.set({
      "loanId": ref.id,
      "requestId": ref.id,
      "investorId": widget.investorId,

      // Requested values
      "requestedAmount": amount,
      "requestedTermMonths": termMonths,
      "requestedRepaymentType": repaymentType,
      "reason": reasonController.text.trim(),

      // Initial loan status
      "status": "pending",

      // Negotiation workflow fields
      "negotiationStatus": "none",

      "proposedAmount": null,
      "proposedTermMonths": null,
      "proposedRepaymentType": null,
      "proposedApy": null,

      "counterOfferAmount": null,
      "counterOfferTermMonths": null,
      "counterOfferRepaymentType": null,
      "counterOfferApy": null,

      // Timestamps
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    });

    setState(() => loading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Loan request submitted")));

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
          "Request Loan",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480), // ⭐ Centered layout
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                const Text(
                  "Loan Amount",
                  style: TextStyle(color: Colors.white70),
                ),
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: "Enter amount",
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
                  "Term (Months)",
                  style: TextStyle(color: Colors.white70),
                ),
                Theme(
                  data: Theme.of(context).copyWith(
                    canvasColor: const Color(0xFF1A1A1A),
                    textTheme: const TextTheme(
                      bodyMedium: TextStyle(color: Colors.white),
                    ),
                  ),
                  child: DropdownButton<int>(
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
                ),

                const SizedBox(height: 20),

                const Text(
                  "Repayment Type",
                  style: TextStyle(color: Colors.white70),
                ),
                Theme(
                  data: Theme.of(context).copyWith(
                    canvasColor: const Color(0xFF1A1A1A),
                    textTheme: const TextTheme(
                      bodyMedium: TextStyle(color: Colors.white),
                    ),
                  ),
                  child: DropdownButton<String>(
                    value: repaymentType,
                    dropdownColor: const Color(0xFF1A1A1A),
                    style: const TextStyle(color: Colors.white),
                    items: const [
                      DropdownMenuItem(
                        value: "amortized",
                        child: Text("Amortized"),
                      ),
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
                ),

                const SizedBox(height: 20),

                const Text("Reason", style: TextStyle(color: Colors.white70)),
                TextField(
                  controller: reasonController,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: "Why do you need this loan?",
                    hintStyle: TextStyle(color: Colors.white38),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white24),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.tealAccent),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: loading ? null : submitRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: loading
                      ? const CircularProgressIndicator(color: Colors.black)
                      : const Text(
                          "Submit Request",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
