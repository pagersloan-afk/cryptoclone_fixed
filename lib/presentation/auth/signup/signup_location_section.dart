import 'package:ecommerce_app/presentation/auth/signup/signup_validators.dart';
import 'package:flutter/material.dart';
import 'signup_controller.dart';
import 'signup_fields.dart';
import 'signup_json_loader.dart';

class SignupLocationSection extends StatefulWidget {
  final SignupController controller;

  const SignupLocationSection({super.key, required this.controller});

  @override
  State<SignupLocationSection> createState() => _SignupLocationSectionState();
}

class _SignupLocationSectionState extends State<SignupLocationSection> {
  List<String> countryNames = [];
  List<String> stateNames = [];
  List<String> cityNames = [];

  @override
  void initState() {
    super.initState();

    // Load country names
    countryNames = widget.controller.allCountries
        .map<String>((c) => c['name'].toString())
        .toList();
  }

  void _onCountrySelected(String? country) {
    final c = widget.controller;

    setState(() {
      c.selectedCountry = country;
      c.selectedState = null;
      c.selectedCity = null;

      // Load states for selected country
      final countryId = SignupJsonLoader.getCountryId(c, country);

      stateNames = c.allStates
          .where((s) => s['country_id'].toString() == countryId)
          .map<String>((s) => s['name'].toString())
          .toList();

      cityNames = [];
    });
  }

  void _onStateSelected(String? state) {
    final c = widget.controller;

    setState(() {
      c.selectedState = state;
      c.selectedCity = null;

      // Load cities for selected state
      cityNames = SignupJsonLoader.getCitiesForState(
        c,
        c.selectedCountry,
        state,
      );
    });
  }

  void _onCitySelected(String? city) {
    final c = widget.controller;
    setState(() => c.selectedCity = city);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ⭐ SEARCHABLE COUNTRY FIELD
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue value) {
              if (value.text.isEmpty) {
                return countryNames; // full list
              }
              return countryNames.where(
                (country) =>
                    country.toLowerCase().contains(value.text.toLowerCase()),
              );
            },
            onSelected: (selected) {
              _onCountrySelected(selected);
            },
            fieldViewBuilder: (context, textController, focusNode, onSubmit) {
              return TextFormField(
                controller: textController,
                focusNode: focusNode,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Country',
                  labelStyle: TextStyle(color: Colors.white70),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Material(
                color: Colors.grey[900],
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options.elementAt(index);
                    return ListTile(
                      title: Text(
                        option,
                        style: const TextStyle(color: Colors.white),
                      ),
                      onTap: () => onSelected(option),
                    );
                  },
                ),
              );
            },
          ),
        ),

        // ⭐ SEARCHABLE STATE FIELD
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue value) {
              if (value.text.isEmpty) return stateNames;
              return stateNames.where(
                (state) =>
                    state.toLowerCase().contains(value.text.toLowerCase()),
              );
            },
            onSelected: (selected) {
              _onStateSelected(selected);
            },
            fieldViewBuilder: (context, textController, focusNode, onSubmit) {
              return TextFormField(
                controller: textController,
                focusNode: focusNode,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'State',
                  labelStyle: TextStyle(color: Colors.white70),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Material(
                color: Colors.grey[900],
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options.elementAt(index);
                    return ListTile(
                      title: Text(
                        option,
                        style: const TextStyle(color: Colors.white),
                      ),
                      onTap: () => onSelected(option),
                    );
                  },
                ),
              );
            },
          ),
        ),

        // ⭐ SEARCHABLE CITY FIELD
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue value) {
              if (value.text.isEmpty) return cityNames;
              return cityNames.where(
                (city) => city.toLowerCase().contains(value.text.toLowerCase()),
              );
            },
            onSelected: (selected) {
              _onCitySelected(selected);
            },
            fieldViewBuilder: (context, textController, focusNode, onSubmit) {
              return TextFormField(
                controller: textController,
                focusNode: focusNode,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'City',
                  labelStyle: TextStyle(color: Colors.white70),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Material(
                color: Colors.grey[900],
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options.elementAt(index);
                    return ListTile(
                      title: Text(
                        option,
                        style: const TextStyle(color: Colors.white),
                      ),
                      onTap: () => onSelected(option),
                    );
                  },
                ),
              );
            },
          ),
        ),

        // ⭐ POSTAL CODE (text field)
        SignupFields.buildTextField(
          'Postal Code',
          controller: c.postalCodeCon,
          signupController: c,
          validator: (value) =>
              SignupValidators.validatePostalCode(value, c.selectedCountry),
        ),
      ],
    );
  }
}
