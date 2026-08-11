import 'package:ecommerce_app/presentation/auth/signup/signup_terms_section.dart';
import 'package:flutter/material.dart';
import 'signup_controller.dart';
import 'signup_fields.dart';
import 'signup_location_section.dart';
import 'signup_investor_section.dart';
import 'signup_service.dart';

class SignupForm extends StatefulWidget {
  final SignupController controller;

  const SignupForm({super.key, required this.controller});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  // ⭐ NEW — Key to access Terms & Conditions state
  final GlobalKey<SignupTermsSectionState> termsKey =
      GlobalKey<SignupTermsSectionState>();

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;

    return Form(
      key: c.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Create Account',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),

          // ⭐ Step indicator (now 4 steps)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              c.totalSteps,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == c.currentStep
                      ? Colors.tealAccent
                      : Colors.white24,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          Expanded(child: SingleChildScrollView(child: _buildStepContent(c))),

          const SizedBox(height: 16),

          // ⭐ Navigation buttons
          Row(
            children: [
              if (c.currentStep > 0)
                TextButton(
                  onPressed: () {
                    setState(() => c.previousStep());
                  },
                  child: const Text(
                    'Back',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),

              const Spacer(),

              // ⭐ Next button (steps 0 → 1 → 2 → 3)
              if (c.currentStep < c.totalSteps - 1)
                ElevatedButton(
                  onPressed: () {
                    setState(() => c.nextStep());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent[700],
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(color: Colors.black),
                  ),
                )
              // ⭐ Register button (final step)
              else
                SizedBox(
                  width: 140,
                  child: ElevatedButton(
                    onPressed: c.isLoading
                        ? null
                        : () async {
                            // ⭐ Terms & Conditions validation
                            final termsState = termsKey.currentState;
                            if (termsState == null || !termsState.hasAgreed) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'You must agree to the Terms & Conditions',
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            await SignupService.submitSignup(context, c);
                            setState(() {});
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent[700],
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: c.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.black,
                            ),
                          )
                        : const Text(
                            'Register',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // ⭐ Step content builder
  Widget _buildStepContent(SignupController c) {
    switch (c.currentStep) {
      case 0:
        return _buildPersonalStep(c);

      case 1:
        return SignupLocationSection(controller: c);

      case 2:
        return SignupInvestorSection(
          controller: c,
          onChanged: () => setState(() {}),
        );

      case 3:
        return SignupTermsSection(key: termsKey);

      default:
        return _buildPersonalStep(c);
    }
  }

  // ⭐ Step 0 — Personal Information
  Widget _buildPersonalStep(SignupController c) {
    return Column(
      children: [
        SignupFields.buildTextField(
          'First Name',
          controller: c.firstNameCon,
          signupController: c,
        ),
        SignupFields.buildTextField(
          'Last Name',
          controller: c.lastNameCon,
          signupController: c,
        ),
        SignupFields.buildTextField(
          'Email',
          controller: c.emailCon,
          signupController: c,
        ),
        SignupFields.buildTextField(
          'Password',
          controller: c.passwordCon,
          obscure: true,
          signupController: c,
        ),
        SignupFields.buildTextField(
          'Phone Number',
          controller: c.phoneCon,
          signupController: c,
        ),
        SignupFields.buildTextField(
          'Address Line 1',
          controller: c.addressLine1Con,
          signupController: c,
        ),
        SignupFields.buildTextField(
          'Address Line 2',
          controller: c.addressLine2Con,
          requiredField: false,
          signupController: c,
        ),
      ],
    );
  }
}
