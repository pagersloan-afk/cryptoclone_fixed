import 'package:flutter/material.dart';
import 'signup_controller.dart';
import 'signup_fields.dart';

class SignupInvestorSection extends StatelessWidget {
  final SignupController controller;
  final VoidCallback onChanged; // ⭐ NEW

  const SignupInvestorSection({
    super.key,
    required this.controller,
    required this.onChanged, // ⭐ NEW
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Are you interested in borrowing or investing?',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        SwitchListTile(
          value: controller.wantsToJoinInvestorProgram,
          onChanged: (val) {
            controller.toggleInvestorProgram(val);
            onChanged(); // ⭐ TRIGGER UI REBUILD
          },
          activeColor: Colors.tealAccent,
          title: const Text(
            'Join as Investor or Borrower',
            style: TextStyle(color: Colors.white),
          ),
        ),

        if (controller.wantsToJoinInvestorProgram) ...[
          const SizedBox(height: 16),
          SignupFields.buildTextField(
            'Annual Income (USD)',
            controller: controller.incomeCon,
            signupController: controller,
          ),
          SignupFields.buildTextField(
            'Net Worth (USD)',
            controller: controller.netWorthCon,
            signupController: controller,
          ),
          SignupFields.buildTextField(
            'Investment Experience',
            controller: controller.experienceCon,
            signupController: controller,
          ),
          SignupFields.buildTextField(
            'Source of Funds',
            controller: controller.sourceOfFundsCon,
            signupController: controller,
          ),
        ],
      ],
    );
  }
}
