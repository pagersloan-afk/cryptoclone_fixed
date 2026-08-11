import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/services/kyc_upload_service.dart';

class KycReviewStep extends StatelessWidget {
  final Map<String, dynamic> investor;

  const KycReviewStep({super.key, required this.investor});

  Future<void> _submitKyc(BuildContext context) async {
    final investorId = investor["uid"];
    final KycUploadService kyc = KycUploadService();

    try {
      // ⭐ Submit KYC → Firestore
      await kyc.submitKyc(investorId);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("KYC submitted for verification")),
      );

      Navigator.pop(context); // return to dashboard
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Submission failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return _container(
      title: "Review & Submit",
      description:
          "Confirm all your details are correct before submitting for verification.",
      children: [
        const Text(
          "Once submitted, your documents will be reviewed within 24 hours.",
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 30),
        _submitButton(context),
      ],
    );
  }

  Widget _container({
    required String title,
    required String description,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _submitButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _submitKyc(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.greenAccent,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Submit for Verification",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
