import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/presentation/home/pages/home.dart';
import 'signup_controller.dart';

class SignupService {
  static Future<void> submitSignup(
    BuildContext context,
    SignupController c,
  ) async {
    if (!c.formKey.currentState!.validate()) return;

    c.isLoading = true;

    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: c.emailCon.text.trim(),
            password: c.passwordCon.text.trim(),
          );

      await userCredential.user?.sendEmailVerification();

      await FirebaseFirestore.instance
          .collection('Users')
          .doc(userCredential.user!.uid)
          .set({
            'userId': userCredential.user!.uid,
            'firstName': c.firstNameCon.text.trim(),
            'lastName': c.lastNameCon.text.trim(),
            'email': c.emailCon.text.trim(),
            'phoneNumber': c.phoneCon.text.trim(),
            'addressLine1': c.addressLine1Con.text.trim(),
            'addressLine2': c.addressLine2Con.text.trim(),
            'city': c.cityCon.text.trim(),
            'state': c.selectedState ?? '',
            'country': c.selectedCountry ?? '',
            'postalCode': c.postalCodeCon.text.trim(),
            'accountBalance': '0.00',
            'status': 'Not verified',
            'walletId': '',
            'isInvestor': c.wantsToJoinInvestorProgram,
            'investorOnboardingStage': c.wantsToJoinInvestorProgram
                ? 'basic_submitted'
                : 'none',
          });

      if (c.wantsToJoinInvestorProgram) {
        await FirebaseFirestore.instance
            .collection('Investors')
            .doc(userCredential.user!.uid)
            .set({
              'investorId': userCredential.user!.uid,
              'income': c.incomeCon.text.trim(),
              'netWorth': c.netWorthCon.text.trim(),
              'experience': c.experienceCon.text.trim(),
              'sourceOfFunds': c.sourceOfFundsCon.text.trim(),
              'totalInvested': 0.0,
              'investedGrowth': 0.0,
              'activeInvestments': 0,
              'newInvestments': 0,
              'totalReturns': 0.0,
              'returnsGrowth': 0.0,
              'averageYield': 0.0,
              'yieldGrowth': 0.0,
              'apy': 0.0,
              'maxLoanEligible': 0.0,
              'monthlyReturn': 0.0,
              'eligibilityScore': 0.0,
              'portfolioGrowth': 0.0,
              'portfolioValue': 0.0,
              'totalGrowth': 0.0,
              'assetAllocation': {},
              'createdAt': Timestamp.now(),
            });

        final walletRef = await FirebaseFirestore.instance
            .collection('Wallets')
            .add({
              'investorId': userCredential.user!.uid,
              'availableBalance': 0.0,
              'lockedBalance': 0.0,
              'totalInvested': 0.0,
              'totalReturns': 0.0,
              'status': 'active',
            });

        await FirebaseFirestore.instance
            .collection('Users')
            .doc(userCredential.user!.uid)
            .update({'walletId': walletRef.id});
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Check your email to verify your account'),
          backgroundColor: Colors.green,
        ),
      );

      _startVerificationCheck(context, c, userCredential.user!);
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'email-already-in-use') {
        message = 'An account already exists with that email.';
      } else if (e.code == 'weak-password') {
        message = 'The password is too weak.';
      } else {
        message = e.message ?? 'An unexpected error occurred.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('An error occurred: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      c.isLoading = false;
    }
  }

  static void _startVerificationCheck(
    BuildContext context,
    SignupController c,
    User user,
  ) {
    c.verificationTimer = Timer.periodic(const Duration(seconds: 5), (
      timer,
    ) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser != null && currentUser.emailVerified) {
        timer.cancel();

        final userDoc = await FirebaseFirestore.instance
            .collection('Users')
            .doc(currentUser.uid)
            .get();

        final isInvestor = userDoc['isInvestor'] ?? false;

        if (isInvestor) {
          Navigator.pushReplacementNamed(context, '/investor-dashboard');
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => HomePage(firstname: c.firstNameCon.text.trim()),
            ),
          );
        }
      }
    });
  }
}
