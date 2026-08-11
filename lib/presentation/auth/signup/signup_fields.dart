import 'package:flutter/material.dart';
import 'signup_controller.dart';

class SignupFields {
  static Widget buildTextField(
    String label, {
    required TextEditingController controller,
    bool obscure = false,
    bool requiredField = true,
    String? Function(String?)? validator, // ⭐ NEW
    required SignupController signupController,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        enabled: !signupController.isLoading,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
        ),

        // ⭐ UPDATED VALIDATOR LOGIC
        validator:
            validator ??
            (requiredField
                ? (value) => value == null || value.isEmpty ? 'Required' : null
                : null),
      ),
    );
  }

  static Widget buildDropdown(
    String label,
    String? selectedValue,
    List<String> items,
    ValueChanged<String?> onChanged,
    SignupController signupController,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: selectedValue,
        items: items
            .map(
              (item) => DropdownMenuItem(
                value: item,
                child: Text(item, style: const TextStyle(color: Colors.white)),
              ),
            )
            .toList(),
        onChanged: signupController.isLoading ? null : onChanged,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
        ),
        dropdownColor: Colors.grey[900],
        iconEnabledColor: Colors.white,
        style: const TextStyle(color: Colors.white),
        validator: (val) => val == null || val.isEmpty ? 'Required' : null,
      ),
    );
  }
}
