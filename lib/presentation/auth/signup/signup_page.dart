import 'package:flutter/material.dart';
import 'signup_form.dart';
import 'signup_controller.dart';
import 'signup_json_loader.dart';

// ⭐ Import ONLY your global header
import 'package:ecommerce_app/presentation/landing/sections/index/header_section.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late final SignupController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SignupController();
    SignupJsonLoader.loadAll(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // ⭐ FULL-WIDTH HEADER (not constrained)
            const HeaderSection(),

            const SizedBox(height: 24),

            // ⭐ Centered signup content
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 40,
                    ),
                    child: SignupForm(controller: _controller),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
