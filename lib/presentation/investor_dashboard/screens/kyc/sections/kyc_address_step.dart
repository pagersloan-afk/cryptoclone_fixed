import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/services/kyc_upload_service.dart';

class KycAddressStep extends StatefulWidget {
  final VoidCallback onNext;
  final Map<String, dynamic> investor;

  const KycAddressStep({
    super.key,
    required this.onNext,
    required this.investor,
  });

  @override
  State<KycAddressStep> createState() => _KycAddressStepState();
}

class _KycAddressStepState extends State<KycAddressStep> {
  String? addressProofUrl;
  String? addressProofName;

  Future<void> uploadAddressProof(BuildContext context) async {
    final investorId = widget.investor["uid"];
    final KycUploadService kyc = KycUploadService();

    try {
      // ⭐ Upload file → returns {url, name}
      final result = await kyc.uploadAddressProof(investorId);

      if (result == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("No file selected")));
        return;
      }

      // ⭐ Extract URL + file name
      final url = result["url"]!;
      final name = result["name"]!;

      setState(() {
        addressProofUrl = url;
        addressProofName = name;
      });

      // ⭐ Save URL to Firestore
      await kyc.saveDocumentUrl(
        investorId: investorId,
        field: "addressProofUrl",
        url: url,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Address proof uploaded successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Upload failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return _container(
      title: "Address Verification",
      description:
          "Upload a recent utility bill or bank statement showing your address.",
      children: [
        // ⭐ Upload Row with File Name Preview
        Row(
          children: [
            TextButton.icon(
              onPressed: () => uploadAddressProof(context),
              icon: const Icon(Icons.upload, color: Colors.tealAccent),
              label: Text(
                addressProofUrl == null ? "Upload Address Proof" : "Uploaded ✓",
                style: const TextStyle(color: Colors.tealAccent),
              ),
            ),
            const Spacer(),
            if (addressProofName != null)
              Text(
                addressProofName!,
                style: const TextStyle(color: Colors.white70),
              ),
          ],
        ),

        const SizedBox(height: 30),

        _nextButton(),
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

  Widget _nextButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: widget.onNext,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.tealAccent,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Continue",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
