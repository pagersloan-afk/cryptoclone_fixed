import 'package:flutter/material.dart';

/// Brand tokens scoped only to the public landing page.
/// This deliberately does not change the app-wide theme or dashboard colors.
class LandingBrand {
  LandingBrand._();

  static const burgundy = Color(0xFF970F14);
  // Compatibility aliases used by existing landing-page widgets.
  static const primary = burgundy;
  static const primaryDark = deepBurgundy;
  static const canvas = Color(0xFFF5F6F8);
  static const deepBurgundy = Color(0xFF4E0C0F);
  static const navy = Color(0xFF142638);
  static const navySoft = Color(0xFF20384B);
  static const ink = Color(0xFF18232D);
  static const body = Color(0xFF526170);
  static const muted = Color(0xFF788592);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE2E6EA);
  static const paleRed = Color(0xFFF8EEEE);
}
