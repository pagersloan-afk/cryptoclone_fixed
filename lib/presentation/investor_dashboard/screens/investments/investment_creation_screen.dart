import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/investments/investment_success_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'investment_plan_model.dart';
import 'investments_screen.dart';

/// ---------------------------------------------------------------------------
/// INVESTMENT CREATION SCREEN
/// ---------------------------------------------------------------------------
/// This screen appears after the user taps “Invest Now” on a plan.
/// It allows the investor to enter an amount, shows expected returns,
/// and writes the final investment document (with planAPY) into Firestore.
/// ---------------------------------------------------------------------------

class InvestmentCreationScreen extends StatefulWidget {
  final String investorId;
  final InvestmentPlan plan;

  const InvestmentCreationScreen({
    super.key,
    required this.investorId,
    required this.plan,
  });

  @override
  State<InvestmentCreationScreen> createState() =>
      _InvestmentCreationScreenState();
}

class _InvestmentCreationScreenState extends State<InvestmentCreationScreen> {
  final TextEditingController _amountController = TextEditingController();
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF050A1A),
        elevation: 0,
        title: Text(
          "Invest in ${widget.plan.name}",
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// -----------------------------------------------------------------
            /// PLAN SUMMARY
            /// -----------------------------------------------------------------
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0A0F29),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.plan.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.plan.description,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _infoChip(
                        "APY",
                        "${widget.plan.planAPY.toStringAsFixed(2)}%",
                      ),
                      const SizedBox(width: 12),
                      _infoChip("Risk", widget.plan.riskLevel),
                      const SizedBox(width: 12),
                      _infoChip(
                        "Duration",
                        "${widget.plan.durationMonths} months",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// -----------------------------------------------------------------
            /// AMOUNT INPUT
            /// -----------------------------------------------------------------
            const Text(
              "Enter Investment Amount",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Minimum: ${currency.format(widget.plan.minAmount)}",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF0A0F29),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// -----------------------------------------------------------------
            /// EXPECTED RETURNS
            /// -----------------------------------------------------------------
            Builder(
              builder: (_) {
                final amount =
                    double.tryParse(_amountController.text.trim()) ?? 0.0;

                final expectedReturn =
                    amount + (amount * widget.plan.planAPY / 100);

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A0F29),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Expected Returns",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        currency.format(expectedReturn),
                        style: const TextStyle(
                          color: Colors.tealAccent,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const Spacer(),

            /// -----------------------------------------------------------------
            /// SUBMIT BUTTON
            /// -----------------------------------------------------------------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final amount =
                      double.tryParse(_amountController.text.trim()) ?? 0.0;
                  final expectedReturn =
                      amount + (amount * widget.plan.planAPY / 100);

                  showDialog(
                    context: context,
                    builder: (_) {
                      return AlertDialog(
                        backgroundColor: const Color(0xFF0A0F29),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: const Text(
                          "Confirm Investment",
                          style: TextStyle(color: Colors.white),
                        ),
                        content: Text(
                          "Amount: \$${amount.toStringAsFixed(2)}\n"
                          "Expected Return: \$${expectedReturn.toStringAsFixed(2)}\n\n"
                          "Do you want to proceed?",
                          style: const TextStyle(color: Colors.white70),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "Cancel",
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              _submitInvestment(); // <-- Only now we write to Firestore
                            },
                            child: const Text(
                              "Confirm",
                              style: TextStyle(color: Colors.tealAccent),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isSubmitting
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text(
                        "Confirm Investment",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ---------------------------------------------------------------------------
  /// SUBMIT INVESTMENT → Write to Firestore
  /// ---------------------------------------------------------------------------
  Future<void> _submitInvestment() async {
    final amount = double.tryParse(_amountController.text.trim()) ?? 0.0;

    if (amount < widget.plan.minAmount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Minimum investment is ${widget.plan.minAmount}"),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final ref = FirebaseFirestore.instance.collection("Investments").doc();

    await ref.set({
      "investmentId": ref.id,
      "investorId": widget.investorId,
      "name": widget.plan.name,
      "type": widget.plan.id,
      "amount": amount,
      "planAPY": widget.plan.planAPY,
      "riskLevel": widget.plan.riskLevel,
      "durationMonths": widget.plan.durationMonths,
      "startDate": Timestamp.now(),
      "maturityDate": Timestamp.now().toDate().add(
        Duration(days: widget.plan.durationMonths * 30),
      ),
      "status": "active",
      "createdAt": Timestamp.now(),
      "updatedAt": Timestamp.now(),
    });

    setState(() => _isSubmitting = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => InvestmentSuccessScreen(
          investorId: widget.investorId,
          planName: widget.plan.name,
          amount: amount,
          expectedReturn: amount + (amount * widget.plan.planAPY / 100),
        ),
      ),
    );
  }

  /// ---------------------------------------------------------------------------
  /// Small reusable info chip
  /// ---------------------------------------------------------------------------
  Widget _infoChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "$label: $value",
        style: const TextStyle(color: Colors.white70),
      ),
    );
  }
}
