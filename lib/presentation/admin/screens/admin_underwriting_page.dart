import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../admin_shell.dart';
import '../common/readable_field.dart';

class AdminUnderwritingPage extends StatefulWidget {
  final String investorId;

  const AdminUnderwritingPage({super.key, required this.investorId});

  @override
  State<AdminUnderwritingPage> createState() => _AdminUnderwritingPageState();
}

class _AdminUnderwritingPageState extends State<AdminUnderwritingPage> {
  final eligibilityController = TextEditingController();
  final maxLoanController = TextEditingController();
  final apyController = TextEditingController();

  bool adminOverride = false;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadInvestor();
  }

  Future<void> _loadInvestor() async {
    final doc = await FirebaseFirestore.instance
        .collection('Investors')
        .doc(widget.investorId)
        .get();

    final data = doc.data() ?? {};

    eligibilityController.text =
        (data['overrideEligibilityScore'] ?? data['eligibilityScore'] ?? 0)
            .toString();

    maxLoanController.text =
        (data['overrideMaxLoanEligible'] ?? data['maxLoanEligible'] ?? 0)
            .toString();

    apyController.text = (data['overrideApy'] ?? data['apy'] ?? 0).toString();

    adminOverride = data['adminOverride'] == true;

    setState(() => loading = false);
  }

  Future<void> _saveOverride() async {
    final overrideEligibility =
        double.tryParse(eligibilityController.text) ?? 0;

    final overrideMaxLoan = double.tryParse(maxLoanController.text) ?? 0;

    final overrideApy = double.tryParse(apyController.text) ?? 0;

    await FirebaseFirestore.instance
        .collection('Investors')
        .doc(widget.investorId)
        .update({
          'adminOverride': adminOverride,
          'overrideEligibilityScore': overrideEligibility,
          'overrideMaxLoanEligible': overrideMaxLoan,
          'overrideApy': overrideApy,
          'updatedAt': FieldValue.serverTimestamp(),
        });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Underwriting override saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      child: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                const Text(
                  'Underwriting Override',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ReadableField(
                  controller: eligibilityController,
                  label: 'Eligibility Score (0–100)',
                ),
                const SizedBox(height: 16),

                ReadableField(
                  controller: maxLoanController,
                  label: 'Max Loan Eligible (USD)',
                ),
                const SizedBox(height: 16),

                ReadableField(controller: apyController, label: 'APY (%)'),
                const SizedBox(height: 20),

                SwitchListTile(
                  title: const Text(
                    'Enable Admin Override',
                    style: TextStyle(color: Colors.white),
                  ),
                  value: adminOverride,
                  onChanged: (v) => setState(() => adminOverride = v),
                  activeColor: Colors.deepPurple,
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: _saveOverride,
                  child: const Text('Save Underwriting Decision'),
                ),
              ],
            ),
    );
  }
}
