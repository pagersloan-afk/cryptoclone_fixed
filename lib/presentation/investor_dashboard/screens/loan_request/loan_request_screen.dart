import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class LoanRequestScreen extends StatefulWidget {
  final String investorId;

  const LoanRequestScreen({super.key, required this.investorId});

  @override
  State<LoanRequestScreen> createState() => _LoanRequestScreenState();
}

class _LoanRequestScreenState extends State<LoanRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _reasonController = TextEditingController();
  final _propertyAddressController = TextEditingController();
  final _propertyCityController = TextEditingController();
  final _propertyStateController = TextEditingController();
  final _propertyZipController = TextEditingController();
  final _propertyTypeOtherController = TextEditingController();
  final _purchasePriceController = TextEditingController();
  final _arvController = TextEditingController();
  final _rehabBudgetController = TextEditingController();
  final _projectDescriptionController = TextEditingController();
  final _entityNameController = TextEditingController();
  final _entityTypeOtherController = TextEditingController();
  final _contactNameController = TextEditingController();
  final _contactEmailController = TextEditingController();
  final _contactPhoneController = TextEditingController();
  final _brokerController = TextEditingController();
  final _experienceDetailsController = TextEditingController();

  // Equity and business-financing details (shown only when relevant).
  final _companyWebsiteController = TextEditingController();
  final _businessDescriptionController = TextEditingController();
  final _currentRevenueController = TextEditingController();
  final _currentMarginController = TextEditingController();
  final _projectedRevenueController = TextEditingController();
  final _projectedMarginController = TextEditingController();
  final _equityStakeController = TextEditingController();
  final _marketPositionController = TextEditingController();
  final _marketGrowthController = TextEditingController();
  final _competitiveAdvantagesController = TextEditingController();
  final _exitStrategyController = TextEditingController();
  final _exitTimeframeController = TextEditingController();
  final _equitySignatureController = TextEditingController();
  final _equitySignatureDateController = TextEditingController();
  final _businessIndustryController = TextEditingController();
  final _businessOwnershipYearsController = TextEditingController();
  final _businessTaxIdController = TextEditingController();

  // Product-specific details for rental, construction and vehicle requests.
  final _monthlyRentController = TextEditingController();
  final _monthlyExpensesController = TextEditingController();
  final _occupancyController = TextEditingController();
  final _unitCountController = TextEditingController();
  final _projectTimelineController = TextEditingController();
  final _permitStatusController = TextEditingController();
  final _contractorController = TextEditingController();
  final _vehicleMakeModelController = TextEditingController();
  final _vehicleYearController = TextEditingController();
  final _vehiclePriceController = TextEditingController();
  final _downPaymentController = TextEditingController();
  final _annualIncomeController = TextEditingController();
  final _employmentStatusController = TextEditingController();
  final _companyContactTitleController = TextEditingController();
  final _companyLegalStructureController = TextEditingController();
  final _marketIssueTypeController = TextEditingController();

  int _termMonths = 12;
  String _repaymentType = 'amortized';
  String _repaymentFrequency = 'Monthly';
  String _loanPurpose = 'Fix & Flip';
  String _equityRegulatoryFiled = 'Not answered';
  String _equityLegalIssues = 'Not answered';
  String _propertyType = 'Single-family';
  String _borrowerType = 'Individual';
  String _creditScore = 'Not sure';
  String _experience = 'First-time borrower';
  String _bankruptcy = 'No';
  String _lawsuits = 'No';
  String _foreclosure = 'No';
  String _felony = 'No';
  String _citizenship = 'U.S. citizen';
  String _constructionExperience = 'No experience';
  String _professionalLicenses = 'No';
  String _purchaseAgreement = 'Not applicable';
  bool _hasCollateral = true;
  bool _hasCoBorrower = false;
  bool _hasAcceptedOffer = false;
  bool _certifyAccurate = false;
  bool _loading = false;

  static const _background = Color(0xFF050A1A);
  static const _panel = Color(0xFF101A2D);
  static const _accent = Colors.tealAccent;

  @override
  void dispose() {
    for (final controller in [
      _amountController, _reasonController, _propertyAddressController,
      _propertyCityController, _propertyStateController, _propertyZipController,
      _propertyTypeOtherController, _purchasePriceController, _arvController,
      _rehabBudgetController, _projectDescriptionController, _entityNameController,
      _entityTypeOtherController, _contactNameController, _contactEmailController,
      _contactPhoneController, _brokerController, _experienceDetailsController,
      _companyWebsiteController, _businessDescriptionController,
      _currentRevenueController, _currentMarginController,
      _projectedRevenueController, _projectedMarginController,
      _equityStakeController, _marketPositionController, _marketGrowthController,
      _competitiveAdvantagesController, _exitStrategyController,
      _exitTimeframeController, _equitySignatureController,
      _equitySignatureDateController, _businessIndustryController,
      _businessOwnershipYearsController, _businessTaxIdController,
      _monthlyRentController, _monthlyExpensesController, _occupancyController,
      _unitCountController, _projectTimelineController, _permitStatusController,
      _contractorController, _vehicleMakeModelController, _vehicleYearController,
      _vehiclePriceController, _downPaymentController, _annualIncomeController,
      _employmentStatusController, _companyContactTitleController,
      _companyLegalStructureController, _marketIssueTypeController,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'This field is required' : null;

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _positiveNumber(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    final parsed = double.tryParse(value.replaceAll(',', '').replaceAll('\$', '').trim());
    if (parsed == null || parsed <= 0) return 'Enter an amount greater than zero';
    return null;
  }

  double? _optionalAmount(TextEditingController controller) {
    if (controller.text.trim().isEmpty) return null;
    return double.tryParse(controller.text.replaceAll(',', '').replaceAll('\$', '').trim());
  }

  Future<void> _submitRequest() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    if (!_certifyAccurate) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please confirm that the information is accurate.')),
      );
      return;
    }

    setState(() => _loading = true);
    try {
      final ref = FirebaseFirestore.instance.collection('Loans').doc();
      final now = FieldValue.serverTimestamp();
      final payload = <String, dynamic>{
        'loanId': ref.id,
        'requestId': ref.id,
        'investorId': widget.investorId,
        'requestedAmount': _optionalAmount(_amountController),
        'requestedTermMonths': _termMonths,
        'requestedRepaymentType': _repaymentType,
        'requestedRepaymentFrequency': _repaymentFrequency,
        'brokerOrReferringParty': _brokerController.text.trim(),
        'reason': _reasonController.text.trim(),
        'loanPurpose': _loanPurpose,
        'loanProductType': _loanPurpose,
        'productDetails': {
          'equity': _loanPurpose == 'Equity Loan' ? {
            'companyName': _entityNameController.text.trim(),
            'legalStructure': _companyLegalStructureController.text.trim(),
            'companyEmail': _contactEmailController.text.trim(),
            'companyPhone': _contactPhoneController.text.trim(),
            'contactPerson': _contactNameController.text.trim(),
            'contactTitle': _companyContactTitleController.text.trim(),
            'website': _companyWebsiteController.text.trim(),
            'businessDescription': _businessDescriptionController.text.trim(),
            'currentAnnualRevenue': _optionalAmount(_currentRevenueController),
            'currentProfitMarginPercent': _optionalAmount(_currentMarginController),
            'projectedRevenueNext12Months': _optionalAmount(_projectedRevenueController),
            'projectedProfitMarginPercent': _optionalAmount(_projectedMarginController),
            'investmentAmountRequested': _optionalAmount(_amountController),
            'useOfFunds': _reasonController.text.trim(),
            'equityStakeOfferedPercent': _optionalAmount(_equityStakeController),
            'marketPositionAndCompetitors': _marketPositionController.text.trim(),
            'marketGrowthFactors': _marketGrowthController.text.trim(),
            'competitiveAdvantages': _competitiveAdvantagesController.text.trim(),
            'exitStrategy': _exitStrategyController.text.trim(),
            'exitTimeframe': _exitTimeframeController.text.trim(),
            'regulatoryDocumentsFiled': _equityRegulatoryFiled,
            'currentLegalIssues': _equityLegalIssues,
            'issueType': _marketIssueTypeController.text.trim(),
            'authorizedRepresentativeSignature': _equitySignatureController.text.trim(),
            'signatureDate': _equitySignatureDateController.text.trim(),
          } : null,
          'business': _loanPurpose == 'Business Loan' ? {
            'website': _companyWebsiteController.text.trim(),
            'industry': _businessIndustryController.text.trim(),
            'yearsOfOwnership': _optionalAmount(_businessOwnershipYearsController),
            'federalTaxId': _businessTaxIdController.text.trim(),
            'annualRevenue': _optionalAmount(_currentRevenueController),
          } : null,
          'rentalAndDscr': ['DSCR', 'Rental'].contains(_loanPurpose) ? {
            'monthlyGrossRent': _optionalAmount(_monthlyRentController),
            'monthlyOperatingExpenses': _optionalAmount(_monthlyExpensesController),
            'occupancyStatus': _occupancyController.text.trim(),
            'unitCount': _optionalAmount(_unitCountController),
          } : null,
          'construction': _loanPurpose == 'New Construction' ? {
            'estimatedProjectTimeline': _projectTimelineController.text.trim(),
            'permitStatus': _permitStatusController.text.trim(),
            'generalContractor': _contractorController.text.trim(),
            'constructionBudget': _optionalAmount(_rehabBudgetController),
          } : null,
          'fixAndFlip': _loanPurpose == 'Fix & Flip' ? {
            'rehabilitationBudget': _optionalAmount(_rehabBudgetController),
            'projectTimeline': _projectTimelineController.text.trim(),
            'exitStrategy': _exitStrategyController.text.trim(),
          } : null,
          'vehicle': _loanPurpose == 'Auto Loan' ? {
            'makeAndModel': _vehicleMakeModelController.text.trim(),
            'year': _vehicleYearController.text.trim(),
            'vehiclePrice': _optionalAmount(_vehiclePriceController),
            'downPayment': _optionalAmount(_downPaymentController),
          } : null,
          'personal': _loanPurpose == 'Personal Loan' ? {
            'annualIncome': _optionalAmount(_annualIncomeController),
            'employmentStatus': _employmentStatusController.text.trim(),
          } : null,
        },
        'property': {
          'hasCollateral': _hasCollateral,
          'type': _propertyType,
          'otherTypeDescription': _propertyType == 'Other' ? _propertyTypeOtherController.text.trim() : null,
          'address': _propertyAddressController.text.trim(),
          'city': _propertyCityController.text.trim(),
          'state': _propertyStateController.text.trim(),
          'postalCode': _propertyZipController.text.trim(),
          'purchasePrice': _optionalAmount(_purchasePriceController),
          'estimatedAfterRepairValue': _optionalAmount(_arvController),
          'rehabilitationBudget': _optionalAmount(_rehabBudgetController),
          'hasAcceptedOffer': _hasAcceptedOffer,
          'purchaseAgreementStatus': _purchaseAgreement,
        },
        'projectDescription': _projectDescriptionController.text.trim(),
        'borrower': {
          'type': _borrowerType,
          'entityName': _entityNameController.text.trim(),
          'contactName': _contactNameController.text.trim(),
          'email': _contactEmailController.text.trim(),
          'phone': _contactPhoneController.text.trim(),
          'hasCoBorrower': _hasCoBorrower,
        },
        'qualification': {
          'creditScoreRange': _creditScore,
          'realEstateExperience': _experience,
          'experienceDetails': _experienceDetailsController.text.trim(),
          'bankruptcyInPastSevenYears': _bankruptcy,
          'activeLawsuits': _lawsuits,
          'foreclosureInPastSevenYears': _foreclosure,
          'felonyOrFraudConviction': _felony,
          'citizenship': _citizenship,
          'groundUpConstructionExperience': _constructionExperience,
          'professionalLicenses': _professionalLicenses,
        },
        'certifications': {'informationAccurate': _certifyAccurate},
        'status': 'pending',
        'negotiationStatus': 'none',
        'proposedAmount': null,
        'proposedTermMonths': null,
        'proposedRepaymentType': null,
        'proposedApy': null,
        'counterOfferAmount': null,
        'counterOfferTermMonths': null,
        'counterOfferRepaymentType': null,
        'counterOfferApy': null,
        'createdAt': now,
        'updatedAt': now,
      };
      await ref.set(payload);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your loan application has been submitted.')),
      );
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('We could not submit your application. Please try again.')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        title: const Text('Loan Application', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
              children: [
                const Text('Tell us about your financing request',
                    style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Complete the sections below. Fields marked required must be completed.',
                    style: TextStyle(color: Colors.white60)),
                const SizedBox(height: 22),
                _section('1. Loan details', 'Requested financing and intended use'),
                _field(_loanPurpose == 'Equity Loan' ? 'Investment amount requested (\$)' : 'Requested loan amount (\$)', _amountController,
                    required: true, validator: _positiveNumber, keyboard: TextInputType.number),
                _dropdown('Loan purpose', _loanPurpose,
                    ['Fix & Flip', 'DSCR', 'Rental', 'New Construction', 'Equity Loan', 'Business Loan', 'Personal Loan', 'Auto Loan', 'Bridge Loan', 'Cash-out Refinance', 'Other'],
                    (v) => setState(() => _loanPurpose = v)),
                _dropdown('Repayment term', '$_termMonths months',
                    ['12 months', '24 months', '36 months', '48 months', '60 months'],
                    (v) => setState(() => _termMonths = int.parse(v.split(' ').first))),
                _dropdown('Preferred repayment structure', _repaymentType,
                    const ['amortized', 'interest_only', 'balloon', 'fixed_principal'],
                    (v) => setState(() => _repaymentType = v),
                    labels: const {'amortized': 'Amortized', 'interest_only': 'Interest only', 'balloon': 'Balloon payment', 'fixed_principal': 'Fixed principal'}),
                _dropdown('Repayment frequency', _repaymentFrequency,
                    const ['Monthly', 'Quarterly', 'At maturity', 'Other'],
                    (v) => setState(() => _repaymentFrequency = v)),
                _field('Broker / referring party (if applicable)', _brokerController),
                _field('Describe how the funds will be used', _reasonController,
                    required: true, maxLines: 3),
                const SizedBox(height: 18),
                _section('2. Property and collateral', 'Provide the details for the property securing or associated with the loan'),
                _choice('Is this request secured by real estate?', _hasCollateral ? 'Yes' : 'No',
                    const ['Yes', 'No'], (v) => setState(() => _hasCollateral = v == 'Yes')),
                _dropdown('Property type', _propertyType,
                    const ['Single-family', 'Multi-family', 'Condominium', 'Townhouse', 'Mixed-use', 'Commercial', 'Land', 'Other'],
                    (v) => setState(() => _propertyType = v)),
                if (_propertyType == 'Other')
                  _field('Describe property type', _propertyTypeOtherController),
                _field('Property street address', _propertyAddressController, required: _hasCollateral),
                _field('City', _propertyCityController, required: _hasCollateral),
                _rowFields(
                  _field('State', _propertyStateController, required: _hasCollateral),
                  _field('ZIP / Postal code', _propertyZipController, required: _hasCollateral),
                ),
                _rowFields(
                  _field('Purchase price (\$)', _purchasePriceController, keyboard: TextInputType.number),
                  _field('Estimated after-repair value (\$)', _arvController, keyboard: TextInputType.number),
                ),
                _field('Estimated renovation / construction budget (\$)', _rehabBudgetController,
                    keyboard: TextInputType.number),
                _choice('Do you have an accepted purchase agreement or contract?',
                    _purchaseAgreement, const ['Yes', 'No', 'Not applicable'],
                    (v) => setState(() {
                      _hasAcceptedOffer = v == 'Yes';
                      _purchaseAgreement = v;
                    })),
                if (_loanPurpose == 'Equity Loan') ...[
                  const SizedBox(height: 18),
                  _section('3. Equity investment details', 'Business, financial performance, ownership offer and exit plan'),
                  _field('Company legal structure (LLC, C-Corp, etc.)', _companyLegalStructureController, required: true),
                  _field('Authorized contact title', _companyContactTitleController, required: true),
                  _field('Company website URL', _companyWebsiteController, keyboard: TextInputType.url),
                  _field('Business description', _businessDescriptionController, required: true, maxLines: 4),
                  _rowFields(
                    _field('Current annual revenue (\$)', _currentRevenueController, keyboard: TextInputType.number),
                    _field('Current profit margin (%)', _currentMarginController, keyboard: TextInputType.number),
                  ),
                  _rowFields(
                    _field('Projected revenue – next 12 months (\$)', _projectedRevenueController, keyboard: TextInputType.number),
                    _field('Projected profit margin (%)', _projectedMarginController, keyboard: TextInputType.number),
                  ),
                  _field('Equity stake offered (%)', _equityStakeController, required: true, keyboard: TextInputType.number),
                  _field('Market position and competitors', _marketPositionController, required: true, maxLines: 3),
                  _field('Key factors driving market growth', _marketGrowthController, maxLines: 3),
                  _field('Competitive advantages', _competitiveAdvantagesController, maxLines: 3),
                  _field('Exit strategy', _exitStrategyController, required: true, maxLines: 4),
                  _field('Potential exit timeframe', _exitTimeframeController),
                  _choice('Have all necessary regulatory documents been filed?', _equityRegulatoryFiled,
                    const ['Not answered', 'Yes', 'No'], (v) => setState(() => _equityRegulatoryFiled = v)),
                  _choice('Are there current legal issues impacting the business?', _equityLegalIssues,
                    const ['Not answered', 'No', 'Yes'], (v) => setState(() => _equityLegalIssues = v)),
                  _field('Issue category (Funding, Legal, Compliance, Other)', _marketIssueTypeController),
                  _field('Authorized representative signature (type full name)', _equitySignatureController, required: true),
                  _field('Signature date', _equitySignatureDateController, required: true),
                ],
                if (_loanPurpose == 'Business Loan') ...[
                  const SizedBox(height: 18),
                  _section('3. Business loan details', 'Business profile and operating information'),
                  _field('Business website', _companyWebsiteController, keyboard: TextInputType.url),
                  _field('Industry type', _businessIndustryController, required: true),
                  _field('Length of business ownership (years)', _businessOwnershipYearsController, keyboard: TextInputType.number),
                  _field('Federal Tax ID (EIN)', _businessTaxIdController),
                  _field('Current annual business revenue (\$)', _currentRevenueController, keyboard: TextInputType.number),
                ],
                if (['DSCR', 'Rental'].contains(_loanPurpose)) ...[
                  const SizedBox(height: 18),
                  _section('3. Rental income and DSCR details', 'Property cash flow information used to assess rental coverage'),
                  _field('Monthly gross rental income (\$)', _monthlyRentController, required: true, keyboard: TextInputType.number),
                  _field('Monthly operating expenses (\$)', _monthlyExpensesController, keyboard: TextInputType.number),
                  _field('Occupancy status / current occupancy', _occupancyController),
                  _field('Number of units', _unitCountController, keyboard: TextInputType.number),
                ],
                if (_loanPurpose == 'New Construction') ...[
                  const SizedBox(height: 18),
                  _section('3. New construction details', 'Development readiness and construction team'),
                  _field('Estimated project timeline', _projectTimelineController, required: true),
                  _field('Permit status', _permitStatusController),
                  _field('General contractor / builder', _contractorController),
                ],
                if (_loanPurpose == 'Fix & Flip') ...[
                  const SizedBox(height: 18),
                  _section('3. Fix & Flip project details', 'Renovation scope and planned exit'),
                  _field('Estimated project timeline', _projectTimelineController, required: true),
                  _field('Planned exit strategy (sale or refinance)', _exitStrategyController, required: true),
                ],
                if (_loanPurpose == 'Auto Loan') ...[
                  const SizedBox(height: 18),
                  _section('3. Vehicle details', 'Information about the vehicle being financed'),
                  _field('Vehicle make and model', _vehicleMakeModelController, required: true),
                  _rowFields(
                    _field('Vehicle year', _vehicleYearController, required: true, keyboard: TextInputType.number),
                    _field('Vehicle price (\$)', _vehiclePriceController, keyboard: TextInputType.number),
                  ),
                  _field('Down payment (\$)', _downPaymentController, keyboard: TextInputType.number),
                ],
                if (_loanPurpose == 'Personal Loan') ...[
                  const SizedBox(height: 18),
                  _section('3. Personal loan details', 'Income and employment information'),
                  _field('Annual income (\$)', _annualIncomeController, required: true, keyboard: TextInputType.number),
                  _field('Employment status', _employmentStatusController, required: true),
                ],
                const SizedBox(height: 18),
                _section('4. Borrower information', 'Who is applying for this loan?'),
                _dropdown('Borrower type', _borrowerType,
                    const ['Individual', 'LLC', 'Corporation', 'Partnership', 'Trust', 'Other'],
                    (v) => setState(() => _borrowerType = v)),
                if (_borrowerType != 'Individual')
                  _field('Legal business / entity name', _entityNameController, required: true),
                _field('Primary contact full name', _contactNameController, required: true),
                _field('Email address', _contactEmailController,
                    required: true, validator: _emailValidator, keyboard: TextInputType.emailAddress),
                _field('Phone number', _contactPhoneController,
                    required: true, keyboard: TextInputType.phone),
                _choice('Is there a co-borrower?', _hasCoBorrower ? 'Yes' : 'No',
                    const ['Yes', 'No'], (v) => setState(() => _hasCoBorrower = v == 'Yes')),
                _field('Project / business overview', _projectDescriptionController, maxLines: 4),
                const SizedBox(height: 18),
                _section('5. Borrower qualifications', 'These answers help our team understand the request'),
                _dropdown('Estimated personal credit score', _creditScore,
                    const ['760+', '720–759', '680–719', '640–679', 'Below 640', 'Not sure'],
                    (v) => setState(() => _creditScore = v)),
                _dropdown('Real estate investment experience', _experience,
                    const ['First-time borrower', '1–2 completed projects', '3–5 completed projects', '6–10 completed projects', 'More than 10 completed projects'],
                    (v) => setState(() => _experience = v)),
                _field('Briefly describe relevant experience', _experienceDetailsController, maxLines: 3),
                _choice('Have you filed for bankruptcy in the past 7 years?', _bankruptcy,
                    const ['No', 'Yes', 'Prefer to discuss'], (v) => setState(() => _bankruptcy = v)),
                _choice('Are there any active lawsuits involving the borrower or entity?', _lawsuits,
                    const ['No', 'Yes', 'Prefer to discuss'], (v) => setState(() => _lawsuits = v)),
                _choice('Has the borrower had a foreclosure in the past 7 years?', _foreclosure,
                    const ['No', 'Yes', 'Prefer to discuss'], (v) => setState(() => _foreclosure = v)),
                _dropdown('Citizenship / residency', _citizenship,
                    const ['U.S. citizen', 'Permanent resident', 'Non-U.S. resident', 'Other / prefer to discuss'],
                    (v) => setState(() => _citizenship = v)),
                _choice('Any felony or fraud conviction?', _felony,
                    const ['No', 'Yes', 'Prefer to discuss'], (v) => setState(() => _felony = v)),
                _dropdown('Ground-up construction experience', _constructionExperience,
                    const ['No experience', 'Some experience', 'Extensive experience'],
                    (v) => setState(() => _constructionExperience = v)),
                _choice('Do you hold relevant professional licenses?', _professionalLicenses,
                    const ['No', 'Yes', 'Not applicable'], (v) => setState(() => _professionalLicenses = v)),
                const SizedBox(height: 18),
                _section('6. Review and submit', 'Please confirm before sending your application'),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12)),
                  child: CheckboxListTile(
                    value: _certifyAccurate,
                    onChanged: (v) => setState(() => _certifyAccurate = v ?? false),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: _accent,
                    checkColor: Colors.black,
                    title: const Text('I confirm that the information provided is accurate and complete to the best of my knowledge.',
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _submitRequest,
                    style: ElevatedButton.styleFrom(backgroundColor: _accent, foregroundColor: Colors.black),
                    child: _loading
                        ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                        : const Text('Submit Loan Application', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _section(String title, String subtitle) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: _panel, borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: _accent, fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ]),
    ),
  );

  Widget _field(String label, TextEditingController controller, {
    bool required = false, String? Function(String?)? validator,
    TextInputType keyboard = TextInputType.text, int maxLines = 1,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: TextFormField(
      controller: controller, keyboardType: keyboard, maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      validator: validator ?? (required ? _required : null),
      decoration: _decoration(label),
    ),
  );

  Widget _dropdown(String label, String value, List<String> values,
      ValueChanged<String> onChanged, {Map<String, String> labels = const {}}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: DropdownButtonFormField<String>(
        value: value, dropdownColor: _panel, style: const TextStyle(color: Colors.white),
        decoration: _decoration(label),
        items: values.map((v) => DropdownMenuItem(value: v, child: Text(labels[v] ?? v))).toList(),
        onChanged: (v) { if (v != null) onChanged(v); },
      ),
    );

  Widget _choice(String label, String value, List<String> values, ValueChanged<String> onChanged) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: DropdownButtonFormField<String>(
        value: value, dropdownColor: _panel, style: const TextStyle(color: Colors.white),
        decoration: _decoration(label),
        items: values.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) { if (v != null) onChanged(v); },
      ),
    );

  Widget _rowFields(Widget first, Widget second) => LayoutBuilder(
    builder: (context, constraints) => constraints.maxWidth < 500
        ? Column(children: [first, second])
        : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: first), const SizedBox(width: 12), Expanded(child: second),
          ]),
  );

  InputDecoration _decoration(String label) => InputDecoration(
    labelText: label, labelStyle: const TextStyle(color: Colors.white60),
    filled: true, fillColor: _panel,
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: Colors.white24)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: _accent)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: Colors.redAccent)),
    focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: Colors.redAccent)),
  );
}
