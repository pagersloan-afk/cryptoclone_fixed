import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/screens/investments/investment_success_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'investment_plan_model.dart';

class InvestmentCreationScreen extends StatefulWidget {
  final String investorId;
  final InvestmentPlan plan;
  final double investorBalance; // ⭐ current available balance

  const InvestmentCreationScreen({
    super.key,
    required this.investorId,
    required this.plan,
    required this.investorBalance,
  });

  @override
  State<InvestmentCreationScreen> createState() =>
      _InvestmentCreationScreenState();
}

class _InvestmentCreationScreenState extends State<InvestmentCreationScreen> {
  final TextEditingController _amountController = TextEditingController();
  bool _isSubmitting = false;

  NumberFormat get _currency =>
      NumberFormat.currency(symbol: '\$', decimalDigits: 2);

  double get _enteredAmount =>
      double.tryParse(_amountController.text.trim()) ?? 0.0;

  double get _expectedReturn =>
      _enteredAmount + (_enteredAmount * widget.plan.planAPY / 100);

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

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
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 20,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PlanSummaryCard(plan: widget.plan),

            const SizedBox(height: 24),

            BalanceSummaryRow(
              balance: widget.investorBalance,
              currency: _currency,
            ),

            const SizedBox(height: 16),

            AmountInputField(
              controller: _amountController,
              minAmount: widget.plan.minAmount,
              currency: _currency,
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 24),

            ExpectedReturnsCard(
              amount: _enteredAmount,
              expectedReturn: _expectedReturn,
              currency: _currency,
            ),

            const Spacer(),

            ConfirmInvestmentButton(
              isSubmitting: _isSubmitting,
              canSubmit: _canSubmit(),
              onPressed: _handleConfirmPressed,
            ),
          ],
        ),
      ),
    );
  }

  bool _canSubmit() {
    final amount = _enteredAmount;

    if (amount <= 0) return false;
    if (amount < widget.plan.minAmount) return false;
    if (amount > widget.investorBalance) return false;

    return true;
  }

  void _handleConfirmPressed() {
    final amount = _enteredAmount;
    final expectedReturn = _expectedReturn;

    if (!_canSubmit()) {
      _showValidationError();
      return;
    }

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
            "Amount: ${_currency.format(amount)}\n"
            "Expected Return: ${_currency.format(expectedReturn)}\n\n"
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
                _submitInvestment(amount, expectedReturn);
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
  }

  void _showValidationError() {
    String message;

    if (_enteredAmount <= 0) {
      message = "Enter a valid investment amount.";
    } else if (_enteredAmount < widget.plan.minAmount) {
      message =
          "Minimum investment is ${_currency.format(widget.plan.minAmount)}.";
    } else if (_enteredAmount > widget.investorBalance) {
      message =
          "Insufficient balance. Available: ${_currency.format(widget.investorBalance)}.";
    } else {
      message = "Please review your investment details.";
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submitInvestment(double amount, double expectedReturn) async {
    setState(() => _isSubmitting = true);

    try {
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

      // TODO: In production, also deduct balance in a transaction-safe way.

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => InvestmentSuccessScreen(
            investorId: widget.investorId,
            planName: widget.plan.name,
            amount: amount,
            expectedReturn: expectedReturn,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Failed to create investment. Please try again."),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }
}

/// PLAN SUMMARY CARD
class PlanSummaryCard extends StatelessWidget {
  final InvestmentPlan plan;

  const PlanSummaryCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F29),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            plan.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            plan.description,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _infoChip("APY", "${plan.planAPY.toStringAsFixed(2)}%"),
              const SizedBox(width: 12),
              _infoChip("Risk", plan.riskLevel),
              const SizedBox(width: 12),
              _infoChip("Duration", "${plan.durationMonths} months"),
            ],
          ),
        ],
      ),
    );
  }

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

/// BALANCE SUMMARY ROW
class BalanceSummaryRow extends StatelessWidget {
  final double balance;
  final NumberFormat currency;

  const BalanceSummaryRow({
    super.key,
    required this.balance,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.account_balance_wallet, color: Colors.tealAccent),
        const SizedBox(width: 8),
        Text(
          "Available Balance: ${currency.format(balance)}",
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

/// AMOUNT INPUT FIELD
class AmountInputField extends StatelessWidget {
  final TextEditingController controller;
  final double minAmount;
  final NumberFormat currency;
  final ValueChanged<String> onChanged;

  const AmountInputField({
    super.key,
    required this.controller,
    required this.minAmount,
    required this.currency,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: "Minimum: ${currency.format(minAmount)}",
            hintStyle: const TextStyle(color: Colors.white38),
            filled: true,
            fillColor: const Color(0xFF0A0F29),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }
}

/// EXPECTED RETURNS CARD
class ExpectedReturnsCard extends StatelessWidget {
  final double amount;
  final double expectedReturn;
  final NumberFormat currency;

  const ExpectedReturnsCard({
    super.key,
    required this.amount,
    required this.expectedReturn,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    final isValid = amount > 0;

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
            isValid ? currency.format(expectedReturn) : "--",
            style: const TextStyle(
              color: Colors.tealAccent,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// CONFIRM BUTTON
class ConfirmInvestmentButton extends StatelessWidget {
  final bool isSubmitting;
  final bool canSubmit;
  final VoidCallback onPressed;

  const ConfirmInvestmentButton({
    super.key,
    required this.isSubmitting,
    required this.canSubmit,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: canSubmit && !isSubmitting ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.tealAccent,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          disabledBackgroundColor: Colors.tealAccent.withOpacity(0.4),
          disabledForegroundColor: Colors.black54,
        ),
        child: isSubmitting
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text(
                "Confirm Investment",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
      ),
    );
  }
}
