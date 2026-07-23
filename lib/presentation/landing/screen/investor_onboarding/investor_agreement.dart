import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/investor_dashboard_page.dart';
import 'package:ecommerce_app/presentation/landing/screen/investor_onboarding/investor_dashboard_screen.dart';
import 'package:flutter/material.dart';

class InvestorAgreementPage extends StatefulWidget {
  final String userId;
  const InvestorAgreementPage({super.key, required this.userId});

  @override
  State<InvestorAgreementPage> createState() => _InvestorAgreementPageState();
}

class _InvestorAgreementPageState extends State<InvestorAgreementPage> {
  bool accepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Investor Agreement"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Investor Agreement",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  "Full investor agreement text goes here...",
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ),

            CheckboxListTile(
              value: accepted,
              onChanged: (val) => setState(() => accepted = val!),
              title: const Text(
                "I agree to the terms",
                style: TextStyle(color: Colors.white),
              ),
              activeColor: Colors.tealAccent,
            ),

            ElevatedButton(
              onPressed: accepted ? _completeOnboarding : null,
              child: const Text("Finish"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _completeOnboarding() async {
    await FirebaseFirestore.instance
        .collection("Investors")
        .doc(widget.userId)
        .update({"investorOnboardingStage": "completed", "isInvestor": true});

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => InvestorDashboardPage(userId: widget.userId),
      ),
    );
  }
}
