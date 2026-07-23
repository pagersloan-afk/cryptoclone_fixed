import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/presentation/landing/screen/investor_onboarding/risk_profile_questionnaire.dart';
import 'package:flutter/material.dart';

class InvestorProofOfFundsPage extends StatefulWidget {
  final String userId;
  const InvestorProofOfFundsPage({super.key, required this.userId});

  @override
  State<InvestorProofOfFundsPage> createState() =>
      _InvestorProofOfFundsPageState();
}

class _InvestorProofOfFundsPageState extends State<InvestorProofOfFundsPage> {
  String? uploadedFileUrl;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Proof of Funds"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Upload Proof of Funds",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _pickFile,
              child: const Text("Select File"),
            ),

            if (uploadedFileUrl != null)
              const Text(
                "File uploaded successfully",
                style: TextStyle(color: Colors.green),
              ),

            const Spacer(),

            ElevatedButton(
              onPressed: uploadedFileUrl == null ? null : _submitProof,
              child: const Text("Continue"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFile() async {
    // TODO: integrate file picker + Firebase Storage upload
    setState(() => uploadedFileUrl = "mock_url");
  }

  Future<void> _submitProof() async {
    setState(() => isLoading = true);

    await FirebaseFirestore.instance
        .collection("Investors")
        .doc(widget.userId)
        .update({
          "proofOfFundsStatus": "submitted",
          "proofOfFundsFile": uploadedFileUrl,
          "investorOnboardingStage": "proof_submitted",
        });

    setState(() => isLoading = false);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InvestorRiskProfilePage(userId: widget.userId),
      ),
    );
  }
}
