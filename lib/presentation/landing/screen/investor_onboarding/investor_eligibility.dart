import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/landing/screen/investor_onboarding/investorproof_of_funds_page.dart';
import 'package:flutter/material.dart';

class InvestorEligibilityPage extends StatefulWidget {
  final String userId;
  const InvestorEligibilityPage({super.key, required this.userId});

  @override
  State<InvestorEligibilityPage> createState() =>
      _InvestorEligibilityPageState();
}

class _InvestorEligibilityPageState extends State<InvestorEligibilityPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _incomeCon = TextEditingController();
  final TextEditingController _netWorthCon = TextEditingController();
  final TextEditingController _experienceCon = TextEditingController();
  final TextEditingController _sourceOfFundsCon = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Investor Eligibility"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                "Investor Eligibility",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              _buildField("Annual Income (USD)", controller: _incomeCon),
              _buildField("Net Worth (USD)", controller: _netWorthCon),
              _buildField("Investment Experience", controller: _experienceCon),
              _buildField("Source of Funds", controller: _sourceOfFundsCon),

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isLoading ? null : _submitEligibility,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text("Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label, {
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? "Required" : null,
      ),
    );
  }

  Future<void> _submitEligibility() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    await FirebaseFirestore.instance
        .collection("Investors")
        .doc(widget.userId)
        .update({
          "accreditationStatus": "submitted",
          "income": _incomeCon.text.trim(),
          "netWorth": _netWorthCon.text.trim(),
          "experience": _experienceCon.text.trim(),
          "sourceOfFunds": _sourceOfFundsCon.text.trim(),
          "investorOnboardingStage": "eligibility_submitted",
        });

    setState(() => isLoading = false);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InvestorProofOfFundsPage(userId: widget.userId),
      ),
    );
  }
}
