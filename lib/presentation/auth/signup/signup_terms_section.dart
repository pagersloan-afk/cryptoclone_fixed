import 'package:flutter/material.dart';

class SignupTermsSection extends StatefulWidget {
  const SignupTermsSection({super.key});

  @override
  State<SignupTermsSection> createState() => SignupTermsSectionState();
}

class SignupTermsSectionState extends State<SignupTermsSection> {
  bool agreed = false;

  bool get hasAgreed => agreed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Investor Sign-Up / Onboarding',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Before completing registration, please acknowledge the following documents:',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 12),
        const _TermItem('Investor Membership Agreement'),
        const _TermItem('Risk Disclosure'),
        const _TermItem('Investment Terms'),
        const _TermItem('Loan Privilege Policy'),
        const _TermItem('Privacy Policy'),
        const _TermItem('AML/KYC Requirements'),
        const SizedBox(height: 16),
        CheckboxListTile(
          value: agreed,
          onChanged: (val) {
            setState(() => agreed = val ?? false);
          },
          activeColor: Colors.tealAccent,
          title: const Text(
            'I have read and agree to all the above terms.',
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
  const _TermItem(this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Colors.tealAccent, size: 18),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
