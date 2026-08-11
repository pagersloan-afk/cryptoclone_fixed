import 'dart:async';
import 'package:flutter/material.dart';

class SignupController {
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;
  Timer? verificationTimer;

  // Step management
  int currentStep = 0;
  int get totalSteps => 4; // 0: personal, 1: location, 2: investor

  // Personal / account
  final TextEditingController firstNameCon = TextEditingController();
  final TextEditingController lastNameCon = TextEditingController();
  final TextEditingController emailCon = TextEditingController();
  final TextEditingController passwordCon = TextEditingController();
  final TextEditingController phoneCon = TextEditingController();
  final TextEditingController addressLine1Con = TextEditingController();
  final TextEditingController addressLine2Con = TextEditingController();
  final TextEditingController postalCodeCon = TextEditingController();
  final TextEditingController cityCon = TextEditingController();

  // Investor
  bool wantsToJoinInvestorProgram = false;
  final TextEditingController incomeCon = TextEditingController();
  final TextEditingController netWorthCon = TextEditingController();
  final TextEditingController experienceCon = TextEditingController();
  final TextEditingController sourceOfFundsCon = TextEditingController();

  // Location
  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  List<dynamic> countries = [];
  List<dynamic> allCountries = [];
  List<dynamic> allStates = [];
  List<dynamic> allStateWithCities = [];

  // Navigation between steps
  void nextStep() {
    if (currentStep < totalSteps - 1) {
      currentStep++;
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
    }
  }

  void toggleInvestorProgram(bool value) {
    wantsToJoinInvestorProgram = value;
  }

  void dispose() {
    verificationTimer?.cancel();
    firstNameCon.dispose();
    lastNameCon.dispose();
    emailCon.dispose();
    passwordCon.dispose();
    phoneCon.dispose();
    addressLine1Con.dispose();
    addressLine2Con.dispose();
    postalCodeCon.dispose();
    cityCon.dispose();
    incomeCon.dispose();
    netWorthCon.dispose();
    experienceCon.dispose();
    sourceOfFundsCon.dispose();
  }
}
