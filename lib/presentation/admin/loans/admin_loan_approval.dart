import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin_shell.dart';
import '../common/readable_field.dart';

class AdminLoanApproval extends StatefulWidget {
  final String loanId;

  const AdminLoanApproval({super.key, required this.loanId});

  @override
  State<AdminLoanApproval> createState() => _AdminLoanApprovalState();
}

class _AdminLoanApprovalState extends State<AdminLoanApproval> {
  final approvedAmountController = TextEditingController();
  final apyController = TextEditingController();
  int termMonths = 36;
  String repaymentType = "amortized";

  Future<void> _approveLoan() async {
    final approvedAmount = double.tryParse(approvedAmountController.text) ?? 0;
    final apy = double.tryParse(apyController.text) ?? 0;

    final loanRef = FirebaseFirestore.instance
        .collection('Loans')
        .doc(widget.loanId);

    final loanSnap = await loanRef.get();
    final loan = loanSnap.data()!;

    // ⭐ Branch repayment calculation by type
    double monthlyPayment;
    double totalPaid;
    double totalInterest;

    final monthlyRate = apy / 100 / 12;

    switch (repaymentType) {
      case "interest_only":
      case "balloon":
        monthlyPayment = approvedAmount * monthlyRate;
        totalInterest = monthlyPayment * termMonths;
        totalPaid = totalInterest + approvedAmount;
        break;

      case "fixed_principal":
        final principalPart = approvedAmount / termMonths;
        monthlyPayment = principalPart + (approvedAmount * monthlyRate);
        totalInterest = (approvedAmount * monthlyRate * termMonths);
        totalPaid = approvedAmount + totalInterest;
        break;

      case "amortized":
      default:
        final factor = (monthlyRate == 0)
            ? termMonths.toDouble()
            : (monthlyRate * pow(1 + monthlyRate, termMonths)) /
                  (pow(1 + monthlyRate, termMonths) - 1);

        monthlyPayment = monthlyRate == 0
            ? approvedAmount / termMonths
            : approvedAmount * factor;
        totalPaid = monthlyPayment * termMonths;
        totalInterest = totalPaid - approvedAmount;
        break;
    }

    // ⭐ UPDATE LOAN AS "APPROVED"
    await loanRef.update({
      "approvedAmount": approvedAmount,
      "approvedTermMonths": termMonths,
      "approvedRepaymentType": repaymentType,
      "approvedApy": apy,

      "monthlyPayment": monthlyPayment,
      "totalInterest": totalInterest,
      "totalPaid": totalPaid,
      "remainingBalance": approvedAmount,

      "status": "approved",
      "negotiationStatus": "none",
      "updatedAt": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Loan approved — awaiting investor decision"),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: ListView(
        children: [
          const Text(
            'Approve Loan',
            style: TextStyle(color: Colors.white, fontSize: 22),
          ),
          const SizedBox(height: 20),

          ReadableField(
            controller: approvedAmountController,
            label: 'Approved Amount (USD)',
          ),
          const SizedBox(height: 16),

          ReadableField(controller: apyController, label: 'APY (%)'),
          const SizedBox(height: 16),

          DropdownButton<int>(
            value: termMonths,
            dropdownColor: const Color(0xFF1A1A1A),
            items: const [
              DropdownMenuItem(value: 12, child: Text("12 Months")),
              DropdownMenuItem(value: 24, child: Text("24 Months")),
              DropdownMenuItem(value: 36, child: Text("36 Months")),
              DropdownMenuItem(value: 48, child: Text("48 Months")),
              DropdownMenuItem(value: 60, child: Text("60 Months")),
            ],
            onChanged: (v) => setState(() => termMonths = v!),
          ),
          const SizedBox(height: 16),

          DropdownButton<String>(
            value: repaymentType,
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
            onChanged: (v) => setState(() => repaymentType = v!),
          ),
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: _approveLoan,
            child: const Text('Approve Loan'),
          ),
        ],
      ),
    );
  }
}
