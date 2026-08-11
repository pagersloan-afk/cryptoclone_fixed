import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/investor_dashboard/services/kyc_upload_service.dart';

class KycIdentityStep extends StatefulWidget {
  final VoidCallback onNext;
  final Map<String, dynamic> investor;

  const KycIdentityStep({
    super.key,
    required this.onNext,
    required this.investor,
  });

  @override
  State<KycIdentityStep> createState() => _KycIdentityStepState();
}

class _KycIdentityStepState extends State<KycIdentityStep> {
  final ssnCtrl = TextEditingController();
  bool ssnFocused = false;

  final KycUploadService _kyc = KycUploadService();

  // ⭐ ID Type Selection
  final List<String> idTypes = [
    "Driver's License",
    "National ID",
    "Passport",
    "Voter's Card",
  ];

  String? selectedIdType;

  // ⭐ Track uploads + file names
  String? idFrontUrl;
  String? idBackUrl;

  String? idFrontName;
  String? idBackName;

  Future<void> uploadFrontId() async {
    final investorId = widget.investor["uid"];

    try {
      final result = await _kyc.uploadGovernmentIdFront(investorId);

      if (result == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("No file selected")));
        return;
      }

      setState(() {
        idFrontUrl = result["url"];
        idFrontName = result["name"];
      });

      await _kyc.saveDocumentUrl(
        investorId: investorId,
        field: "idFrontUrl",
        url: result["url"]!,
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Front side uploaded")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Upload failed: $e")));
    }
  }

  Future<void> uploadBackId() async {
    final investorId = widget.investor["uid"];

    try {
      final result = await _kyc.uploadGovernmentIdBack(investorId);

      if (result == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("No file selected")));
        return;
      }

      setState(() {
        idBackUrl = result["url"];
        idBackName = result["name"];
      });

      await _kyc.saveDocumentUrl(
        investorId: investorId,
        field: "idBackUrl",
        url: result["url"]!,
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Back side uploaded")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Upload failed: $e")));
    }
  }

  Future<void> saveSsnAndContinue() async {
    final investorId = widget.investor["uid"];
    final userId = widget.investor["uid"];

    if (selectedIdType == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please select ID type")));
      return;
    }

    if (idFrontUrl == null || idBackUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Upload both front and back of ID")),
      );
      return;
    }

    try {
      await _kyc.saveSsn(userId: userId, ssn: ssnCtrl.text.trim());

      await _kyc.saveIdType(investorId: investorId, idType: selectedIdType!);

      widget.onNext();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to save: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return _container(
      title: "Identity Verification",
      description:
          "Enter your SSN, select your ID type, and upload both front and back of your government-issued ID.",
      children: [
        // ⭐ SSN FIELD
        Focus(
          onFocusChange: (focus) => setState(() => ssnFocused = focus),
          child: TextField(
            controller: ssnCtrl,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              labelText: ssnFocused ? "SSN" : "123-45-6789",
              labelStyle: TextStyle(
                color: ssnFocused ? Colors.tealAccent : Colors.white38,
              ),
              filled: true,
              fillColor: Colors.white.withOpacity(0.08),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // ⭐ ID TYPE DROPDOWN
        DropdownButtonFormField<String>(
          value: selectedIdType,
          dropdownColor: const Color(0xFF0A0F29),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.08),
            labelText: "Select ID Type",
            labelStyle: const TextStyle(color: Colors.white70),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: idTypes
              .map(
                (type) => DropdownMenuItem(
                  value: type,
                  child: Text(
                    type,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              )
              .toList(),
          onChanged: (v) => setState(() => selectedIdType = v),
        ),

        const SizedBox(height: 20),

        // ⭐ FRONT ID UPLOAD ROW WITH PREVIEW
        Row(
          children: [
            TextButton.icon(
              onPressed: uploadFrontId,
              icon: const Icon(Icons.upload, color: Colors.tealAccent),
              label: Text(
                idFrontUrl == null ? "Upload Front Side" : "Front Uploaded ✓",
                style: const TextStyle(color: Colors.tealAccent),
              ),
            ),
            const Spacer(),
            if (idFrontName != null)
              Text(idFrontName!, style: const TextStyle(color: Colors.white70)),
          ],
        ),

        const SizedBox(height: 10),

        // ⭐ BACK ID UPLOAD ROW WITH PREVIEW
        Row(
          children: [
            TextButton.icon(
              onPressed: uploadBackId,
              icon: const Icon(Icons.upload, color: Colors.tealAccent),
              label: Text(
                idBackUrl == null ? "Upload Back Side" : "Back Uploaded ✓",
                style: const TextStyle(color: Colors.tealAccent),
              ),
            ),
            const Spacer(),
            if (idBackName != null)
              Text(idBackName!, style: const TextStyle(color: Colors.white70)),
          ],
        ),

        const SizedBox(height: 30),

        // ⭐ Continue Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: saveSsnAndContinue,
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
        ),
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
}
