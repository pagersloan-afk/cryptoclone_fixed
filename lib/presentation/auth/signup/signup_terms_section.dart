import 'package:ecommerce_app/presentation/landing/sections/legal/legal_documents_screen.dart';
import 'package:flutter/material.dart';

class SignupTermsSection extends StatefulWidget {
  const SignupTermsSection({super.key});

  @override
  State<SignupTermsSection> createState() => SignupTermsSectionState();
}

class SignupTermsSectionState extends State<SignupTermsSection> {
  bool agreed = false;

  bool get hasAgreed => agreed;

  static const List<String> _termItems = [
    'Platform Terms of Service',
    'Borrowing Terms & Conditions',
    'Investment Terms & Conditions',
    'Risk Disclosure',
    'Fees, Repayment & Loan Privileges',
    'Privacy Policy',
    'AML/KYC Requirements',
  ];

  void _openLegalDocuments(String sectionTitle) {
    LegalDocumentsScreen.openDocument(context, sectionTitle);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Borrower & Investor Agreement',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Before completing registration, please review the following terms and policies:',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 12),

        ..._termItems.map(
          (title) =>
              _TermItem(label: title, onTap: () => _openLegalDocuments(title)),
        ),

        const SizedBox(height: 16),
        CheckboxListTile(
          value: agreed,
          onChanged: (val) {
            setState(() => agreed = val ?? false);
          },
          activeColor: Colors.tealAccent,
          title: const Text(
            'I have read and agree to the applicable terms and policies above.',
            style: TextStyle(color: Colors.white),
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    );
  }
}

class _TermItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _TermItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.description_outlined,
                  color: Colors.tealAccent,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white70,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white54,
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
