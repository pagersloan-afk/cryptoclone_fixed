class SignupValidators {
  static String? validatePostalCode(String? value, String? country) {
    if (value == null || value.trim().isEmpty) {
      return 'Postal Code is required';
    }

    final code = value.trim();

    // ⭐ COUNTRY‑AWARE VALIDATION
    switch (country?.toLowerCase()) {
      // ---------------------------
      // 🇺🇸 UNITED STATES (ZIP / ZIP+4)
      // ---------------------------
      case 'united states':
      case 'usa':
      case 'us':
        final usRegex = RegExp(r'^\d{5}(-\d{4})?$');
        if (!usRegex.hasMatch(code)) {
          return 'Invalid US ZIP Code (e.g., 12345 or 12345-6789)';
        }
        return null;

      // ---------------------------
      // 🇬🇧 UNITED KINGDOM (complex alphanumeric)
      // ---------------------------
      case 'united kingdom':
      case 'uk':
        final ukRegex = RegExp(
          r'^[A-Z]{1,2}\d[A-Z\d]?\s*\d[A-Z]{2}$',
          caseSensitive: false,
        );
        if (!ukRegex.hasMatch(code)) {
          return 'Invalid UK Postcode (e.g., SW1A 1AA)';
        }
        return null;

      // ---------------------------
      // 🇨🇦 CANADA (A1A 1A1)
      // ---------------------------
      case 'canada':
        final caRegex = RegExp(
          r'^[A-Z]\d[A-Z]\s?\d[A-Z]\d$',
          caseSensitive: false,
        );
        if (!caRegex.hasMatch(code)) {
          return 'Invalid Canadian Postal Code (e.g., K1A 0B1)';
        }
        return null;

      // ---------------------------
      // 🇳🇬 NIGERIA (6 digits)
      // ---------------------------
      case 'nigeria':
        final ngRegex = RegExp(r'^\d{6}$');
        if (!ngRegex.hasMatch(code)) {
          return 'Invalid Nigerian Postal Code (6 digits)';
        }
        return null;

      // ---------------------------
      // 🇮🇳 INDIA (6 digits)
      // ---------------------------
      case 'india':
        final inRegex = RegExp(r'^\d{6}$');
        if (!inRegex.hasMatch(code)) {
          return 'Invalid Indian Postal Code (6 digits)';
        }
        return null;

      // ---------------------------
      // 🇩🇪 GERMANY (5 digits)
      // ---------------------------
      case 'germany':
        final deRegex = RegExp(r'^\d{5}$');
        if (!deRegex.hasMatch(code)) {
          return 'Invalid German Postal Code (5 digits)';
        }
        return null;

      // ---------------------------
      // 🇫🇷 FRANCE (5 digits)
      // ---------------------------
      case 'france':
        final frRegex = RegExp(r'^\d{5}$');
        if (!frRegex.hasMatch(code)) {
          return 'Invalid French Postal Code (5 digits)';
        }
        return null;

      // ---------------------------
      // ⭐ DEFAULT: Accept alphanumeric 3–10 chars
      // ---------------------------
      default:
        final defaultRegex = RegExp(r'^[A-Za-z0-9\- ]{3,10}$');
        if (!defaultRegex.hasMatch(code)) {
          return 'Invalid Postal Code';
        }
        return null;
    }
  }
}
