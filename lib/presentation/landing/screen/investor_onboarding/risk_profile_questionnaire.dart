import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/landing/screen/investor_onboarding/investor_agreement.dart';
import 'package:flutter/material.dart';

class InvestorRiskProfilePage extends StatefulWidget {
  final String userId;
  const InvestorRiskProfilePage({super.key, required this.userId});

  @override
  State<InvestorRiskProfilePage> createState() =>
      _InvestorRiskProfilePageState();
}

class _InvestorRiskProfilePageState extends State<InvestorRiskProfilePage> {
  String? selectedRiskLevel;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Risk Profile"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Risk Profile",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            _buildRadio("Conservative"),
            _buildRadio("Balanced"),
            _buildRadio("Aggressive"),

            const Spacer(),

            ElevatedButton(
              onPressed: selectedRiskLevel == null ? null : _submitRisk,
              child: const Text("Continue"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadio(String label) {
    return RadioListTile(
      value: label,
      groupValue: selectedRiskLevel,
      onChanged: (val) => setState(() => selectedRiskLevel = val),
      title: Text(label, style: const TextStyle(color: Colors.white)),
      activeColor: Colors.tealAccent,
    );
  }

  Future<void> _submitRisk() async {
    setState(() => isLoading = true);

    await FirebaseFirestore.instance
        .collection("Investors")
        .doc(widget.userId)
        .update({
          "riskProfileStatus": "submitted",
          "riskLevel": selectedRiskLevel,
          "investorOnboardingStage": "risk_submitted",
        });

    setState(() => isLoading = false);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InvestorAgreementPage(userId: widget.userId),
      ),
    );
  }
}
