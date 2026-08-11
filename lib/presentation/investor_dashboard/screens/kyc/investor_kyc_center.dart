import 'package:flutter/material.dart';
import 'sections/kyc_stepper.dart';
import 'sections/kyc_identity_step.dart';
import 'sections/kyc_address_step.dart';
import 'sections/kyc_liveness_step.dart';
import 'sections/kyc_review_step.dart';

class InvestorKycCenter extends StatefulWidget {
  final Map<String, dynamic> investor;

  const InvestorKycCenter({super.key, required this.investor});

  @override
  State<InvestorKycCenter> createState() => _InvestorKycCenterState();
}

class _InvestorKycCenterState extends State<InvestorKycCenter> {
  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: const Color(0xFF050A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F29),
        elevation: 0,
        title: const Text(
          "KYC Verification",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isDesktop ? 650 : double.infinity,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(),
                const SizedBox(height: 30),

                KycStepper(currentStep: currentStep),
                const SizedBox(height: 40),

                _stepContent(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Complete your verification",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "To unlock your investment dashboard, please complete all KYC steps.",
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }

  Widget _stepContent() {
    switch (currentStep) {
      case 0:
        return KycIdentityStep(
          onNext: () => setState(() => currentStep++),
          investor: widget.investor,
        );
      case 1:
        return KycAddressStep(
          onNext: () => setState(() => currentStep++),
          investor: widget.investor,
        );
      case 2:
        return KycLivenessStep(
          onNext: () => setState(() => currentStep++),
          investor: widget.investor,
        );
      case 3:
        return KycReviewStep(investor: widget.investor);
      default:
        return const SizedBox();
    }
  }
}
