import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Reusable text field for dark theme
class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white30),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white30),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blueAccent),
        ),
      ),
    );
  }
}

class SetPriceAlertPage extends StatefulWidget {
  final String coinId;

  const SetPriceAlertPage({super.key, required this.coinId});

  @override
  State<SetPriceAlertPage> createState() => _SetPriceAlertPageState();
}

class _SetPriceAlertPageState extends State<SetPriceAlertPage> {
  final emailController = TextEditingController();
  final upController = TextEditingController();
  final downController = TextEditingController();

  bool loading = false;

  Future<void> saveAlert() async {
    final email = emailController.text.trim();
    final upValue = double.tryParse(upController.text.trim());
    final downValue = double.tryParse(downController.text.trim());

    if (email.isEmpty) return;

    setState(() => loading = true);

    await Supabase.instance.client.from('price_alert_subscribers').insert({
      'email': email,
      'threshold_up': upValue,
      'threshold_down': downValue,
      'coin_id': widget.coinId,
    });

    setState(() => loading = false);

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010206),
      appBar: AppBar(
        title: Text("Set Price Alert (${widget.coinId})"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                AppTextField(controller: emailController, label: "Email"),
                const SizedBox(height: 20),

                AppTextField(
                  controller: upController,
                  label: "Alert me if price goes ABOVE",
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                AppTextField(
                  controller: downController,
                  label: "Alert me if price goes BELOW",
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: loading ? null : saveAlert,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Save Alert",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
