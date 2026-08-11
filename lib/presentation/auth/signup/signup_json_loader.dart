import 'dart:convert';
import 'package:flutter/services.dart';
import 'signup_controller.dart';

class SignupJsonLoader {
  static Future<void> loadAll(SignupController controller) async {
    controller.countries = await _loadJson('countries.json');
    controller.allCountries = controller.countries;
    controller.allStates = await _loadJson('states.json');
    controller.allStateWithCities = await _loadJson('states-cities.json');
  }

  static Future<List<dynamic>> _loadJson(String fileName) async {
    final data = await rootBundle.loadString('assets/data/$fileName');
    return jsonDecode(data);
  }

  static String? getCountryId(SignupController c, String? countryName) {
    final match = c.allCountries.firstWhere(
      (x) => x['name'] == countryName,
      orElse: () => null,
    );
    return match?['id']?.toString();
  }

  static String? getCountryCode(SignupController c, String? countryName) {
    final match = c.allCountries.firstWhere(
      (x) => x['name'] == countryName,
      orElse: () => null,
    );
    return match?['iso2'];
  }

  static String? getStateCode(
    SignupController c,
    String? stateName,
    String? countryName,
  ) {
    if (stateName == null || countryName == null) return null;
    final countryId = getCountryId(c, countryName);

    final match = c.allStates.firstWhere(
      (s) =>
          s['name'].toString().toLowerCase().trim() ==
              stateName.toLowerCase().trim() &&
          s['country_id'].toString() == countryId,
      orElse: () => null,
    );

    return match?['iso2'];
  }

  static List<String> getCitiesForState(
    SignupController c,
    String? countryName,
    String? stateName,
  ) {
    final countryId = getCountryId(c, countryName);
    final stateCode = getStateCode(c, stateName, countryName);

    final match = c.allStateWithCities.firstWhere(
      (s) =>
          s['state_code'] == stateCode &&
          s['country_id'].toString() == countryId,
      orElse: () => null,
    );

    if (match == null || match['cities'] == null) return [];
    return List<String>.from(match['cities'].map((x) => x['name']));
  }
}
