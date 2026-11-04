import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/configs/theme/investors_brand.dart';
import '../../shared/templates/investors_interior_template.dart';

/// Interactive, educational mortgage and real-estate financing estimators.
/// All calculations run locally in the browser; no borrower data is submitted.
class MortgageToolsPage extends StatefulWidget {
  const MortgageToolsPage({super.key});

  @override
  State<MortgageToolsPage> createState() => _MortgageToolsPageState();
}

class _MortgageToolsPageState extends State<MortgageToolsPage> {
  int _selected = 0;

  static const _tools = [
    (
      'Mortgage payment',
      Icons.home_work_outlined,
      'Estimate a monthly home payment.',
    ),
    (
      'Rental property',
      Icons.apartment_rounded,
      'Model rental cash flow and returns.',
    ),
    (
      'DSCR',
      Icons.assessment_outlined,
      'Compare property income with debt service.',
    ),
    (
      'Refinance',
      Icons.refresh_rounded,
      'Compare current and proposed financing.',
    ),
    (
      'Fix & flip',
      Icons.construction_outlined,
      'Estimate project costs and resale profit.',
    ),
    (
      'Construction',
      Icons.domain_add_outlined,
      'Estimate project cost, leverage and equity.',
    ),
  ];

  late final Map<String, TextEditingController> _c = {
    // Mortgage
    'price': _ctrl('400000'), 'down': _ctrl('20'), 'rate': _ctrl('6.5'),
    'term': _ctrl('30'), 'tax': _ctrl('4800'), 'insurance': _ctrl('1800'),
    'hoa': _ctrl('0'), 'pmi': _ctrl('0'),
    // Rental
    'rent': _ctrl('3200'), 'vacancy': _ctrl('5'), 'maintenance': _ctrl('200'),
    'r_tax': _ctrl('4800'), 'r_ins': _ctrl('1800'), 'r_hoa': _ctrl('150'),
    'r_down': _ctrl('25'), 'r_rate': _ctrl('7.25'), 'r_term': _ctrl('30'),
    // DSCR
    'd_rent': _ctrl('4000'), 'd_other': _ctrl('0'), 'd_vacancy': _ctrl('5'),
    'd_tax': _ctrl('500'), 'd_ins': _ctrl('180'), 'd_hoa': _ctrl('100'),
    'd_maintenance': _ctrl('150'), 'd_loan': _ctrl('300000'),
    'd_rate': _ctrl('7.5'), 'd_term': _ctrl('30'),
    // Refinance
    'balance': _ctrl('300000'), 'current_rate': _ctrl('7.5'),
    'remaining': _ctrl('25'), 'new_rate': _ctrl('6.25'),
    'new_term': _ctrl('30'), 'closing': _ctrl('6000'),
    // Fix and flip
    'purchase': _ctrl('250000'), 'rehab': _ctrl('60000'),
    'project_costs': _ctrl('12000'), 'arv': _ctrl('390000'),
    'sale_cost': _ctrl('6'), 'flip_loan': _ctrl('240000'),
    'flip_rate': _ctrl('10'), 'flip_months': _ctrl('8'),
    // Construction
    'land': _ctrl('100000'), 'hard': _ctrl('450000'),
    'soft': _ctrl('60000'), 'contingency': _ctrl('10'),
    'ltc': _ctrl('70'), 'c_rate': _ctrl('9'), 'c_months': _ctrl('12'),
  };

  TextEditingController _ctrl(String value) =>
      TextEditingController(text: value);

  @override
  void dispose() {
    for (final controller in _c.values) {
      controller.dispose();
    }
    super.dispose();
  }

  double _v(String key) =>
      double.tryParse(_c[key]?.text.replaceAll(',', '').trim() ?? '') ?? 0;
  double _payment(double principal, double annualRate, int years) {
    if (principal <= 0 || years <= 0) return 0;
    final monthlyRate = annualRate / 1200;
    final count = years * 12;
    if (monthlyRate == 0) return principal / count;
    final factor = (1 + monthlyRate);
    final power = _pow(factor, count);
    return principal * monthlyRate * power / (power - 1);
  }

  double _pow(double base, int exponent) {
    var result = 1.0;
    for (var i = 0; i < exponent; i++) {
      result *= base;
    }
    return result;
  }

  String _cash(double value) {
    final negative = value < 0;
    final rounded = value.abs().toStringAsFixed(0);
    final chars = rounded.split('');
    final out = StringBuffer();
    for (var i = 0; i < chars.length; i++) {
      if (i > 0 && (chars.length - i) % 3 == 0) out.write(',');
      out.write(chars[i]);
    }
    return '${negative ? '-\$' : '\$'}$out';
  }

  String _pct(double value) => '${value.toStringAsFixed(2)}%';
  String _ratio(double value) => '${value.toStringAsFixed(2)}x';

  Widget _field(String key, String label, {String? prefix, String? suffix}) {
    return SizedBox(
      width: 220,
      child: TextField(
        controller: _c[key],
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefix,
          suffixText: suffix,
          filled: true,
          fillColor: const Color(0xFFF8F9FA),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: InvestorsBrand.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: InvestorsBrand.border),
          ),
        ),
      ),
    );
  }

  List<Widget> _inputs() {
    switch (_selected) {
      case 0:
        return [
          _field('price', 'Purchase price', prefix: '\$'),
          _field('down', 'Down payment', suffix: '%'),
          _field('rate', 'Interest rate', suffix: '%'),
          _field('term', 'Loan term', suffix: 'years'),
          _field('tax', 'Annual property tax', prefix: '\$'),
          _field('insurance', 'Annual insurance', prefix: '\$'),
          _field('hoa', 'Monthly HOA', prefix: '\$'),
          _field('pmi', 'Monthly PMI (if applicable)', prefix: '\$'),
        ];
      case 1:
        return [
          _field('price', 'Property purchase price', prefix: '\$'),
          _field('r_down', 'Down payment', suffix: '%'),
          _field('r_rate', 'Interest rate', suffix: '%'),
          _field('r_term', 'Loan term', suffix: 'years'),
          _field('rent', 'Monthly gross rent', prefix: '\$'),
          _field('vacancy', 'Vacancy allowance', suffix: '%'),
          _field('r_tax', 'Annual property tax', prefix: '\$'),
          _field('r_ins', 'Annual insurance', prefix: '\$'),
          _field('maintenance', 'Monthly maintenance reserve', prefix: '\$'),
          _field('r_hoa', 'Monthly HOA', prefix: '\$'),
        ];
      case 2:
        return [
          _field('d_rent', 'Monthly qualifying rent', prefix: '\$'),
          _field('d_other', 'Other monthly income', prefix: '\$'),
          _field('d_vacancy', 'Vacancy allowance', suffix: '%'),
          _field('d_tax', 'Monthly property tax', prefix: '\$'),
          _field('d_ins', 'Monthly insurance', prefix: '\$'),
          _field('d_hoa', 'Monthly HOA', prefix: '\$'),
          _field('d_maintenance', 'Monthly operating reserve', prefix: '\$'),
          _field('d_loan', 'Proposed loan amount', prefix: '\$'),
          _field('d_rate', 'Interest rate', suffix: '%'),
          _field('d_term', 'Amortization term', suffix: 'years'),
        ];
      case 3:
        return [
          _field('balance', 'Current loan balance', prefix: '\$'),
          _field('current_rate', 'Current interest rate', suffix: '%'),
          _field('remaining', 'Remaining term', suffix: 'years'),
          _field('new_rate', 'New interest rate', suffix: '%'),
          _field('new_term', 'New loan term', suffix: 'years'),
          _field('closing', 'Estimated closing costs', prefix: '\$'),
        ];
      case 4:
        return [
          _field('purchase', 'Purchase price', prefix: '\$'),
          _field('rehab', 'Renovation budget', prefix: '\$'),
          _field('project_costs', 'Closing and holding costs', prefix: '\$'),
          _field('arv', 'After-repair value (ARV)', prefix: '\$'),
          _field('sale_cost', 'Selling costs', suffix: '%'),
          _field('flip_loan', 'Estimated loan amount', prefix: '\$'),
          _field('flip_rate', 'Loan interest rate', suffix: '%'),
          _field('flip_months', 'Project duration', suffix: 'months'),
        ];
      default:
        return [
          _field('land', 'Land acquisition', prefix: '\$'),
          _field('hard', 'Hard construction costs', prefix: '\$'),
          _field('soft', 'Soft costs', prefix: '\$'),
          _field('contingency', 'Contingency reserve', suffix: '%'),
          _field('ltc', 'Loan-to-cost assumption', suffix: '%'),
          _field('c_rate', 'Interest rate', suffix: '%'),
          _field('c_months', 'Construction period', suffix: 'months'),
        ];
    }
  }

  List<(String, String)> _results() {
    switch (_selected) {
      case 0:
        final price = _v('price');
        final down = price * _v('down') / 100;
        final loan = (price - down).clamp(0, double.infinity).toDouble();
        final pi = _payment(loan, _v('rate'), _v('term').round());
        final taxes = _v('tax') / 12;
        final insurance = _v('insurance') / 12;
        final total = pi + taxes + insurance + _v('hoa') + _v('pmi');
        return [
          ('Estimated monthly payment', _cash(total)),
          ('Principal & interest', _cash(pi)),
          ('Property tax / insurance', '${_cash(taxes)} / ${_cash(insurance)}'),
          ('Estimated loan amount', _cash(loan)),
          ('Down payment', _cash(down)),
          (
            'Total interest over term',
            _cash((pi * _v('term').round() * 12) - loan),
          ),
        ];
      case 1:
        final price = _v('price');
        final loan = price * (1 - _v('r_down') / 100);
        final pi = _payment(loan, _v('r_rate'), _v('r_term').round());
        final effectiveRent = _v('rent') * (1 - _v('vacancy') / 100);
        final monthlyNoi =
            effectiveRent -
            _v('r_tax') / 12 -
            _v('r_ins') / 12 -
            _v('maintenance') -
            _v('r_hoa');
        final monthlyCash = monthlyNoi - pi;
        final equity = price - loan;
        final annualNoi = monthlyNoi * 12;
        final double coc = equity > 0 ? monthlyCash * 12 / equity * 100 : 0.0;
        return [
          ('Estimated monthly cash flow', _cash(monthlyCash)),
          ('Monthly net operating income', _cash(monthlyNoi)),
          ('Principal & interest', _cash(pi)),
          (
            'Cap rate (estimated)',
            _pct(price > 0 ? annualNoi / price * 100 : 0),
          ),
          ('Cash-on-cash return', _pct(coc)),
          ('Initial down payment', _cash(equity)),
        ];
      case 2:
        final rent =
            (_v('d_rent') + _v('d_other')) * (1 - _v('d_vacancy') / 100);
        final noi =
            rent -
            _v('d_tax') -
            _v('d_ins') -
            _v('d_hoa') -
            _v('d_maintenance');
        final debt = _payment(_v('d_loan'), _v('d_rate'), _v('d_term').round());
        final double dscr = debt > 0 ? noi / debt : 0.0;
        return [
          ('Estimated monthly NOI', _cash(noi)),
          ('Monthly principal & interest', _cash(debt)),
          ('Estimated DSCR', _ratio(dscr)),
          ('Annualized NOI', _cash(noi * 12)),
          ('Annual debt service', _cash(debt * 12)),
          ('Monthly surplus / shortfall', _cash(noi - debt)),
        ];
      case 3:
        final balance = _v('balance');
        final oldPayment = _payment(
          balance,
          _v('current_rate'),
          _v('remaining').round(),
        );
        final newPayment = _payment(
          balance + _v('closing'),
          _v('new_rate'),
          _v('new_term').round(),
        );
        final savings = oldPayment - newPayment;
        final breakEven = savings > 0 ? _v('closing') / savings : 0;
        return [
          ('Estimated current payment', _cash(oldPayment)),
          ('Estimated new payment', _cash(newPayment)),
          ('Monthly payment difference', _cash(savings)),
          (
            'Estimated break-even',
            savings > 0
                ? '${breakEven.toStringAsFixed(1)} months'
                : 'No monthly savings',
          ),
          ('New estimated loan balance', _cash(balance + _v('closing'))),
        ];
      case 4:
        final purchase = _v('purchase');
        final rehab = _v('rehab');
        final costs = _v('project_costs');
        final arv = _v('arv');
        final saleCosts = arv * _v('sale_cost') / 100;
        final interest =
            _v('flip_loan') *
            (_v('flip_rate') / 100) *
            (_v('flip_months') / 12);
        final totalCost = purchase + rehab + costs + saleCosts + interest;
        final profit = arv - totalCost;
        final equity = purchase + rehab + costs - _v('flip_loan');
        return [
          ('Estimated project profit', _cash(profit)),
          ('Total estimated project costs', _cash(totalCost)),
          ('Selling costs', _cash(saleCosts)),
          ('Estimated financing interest', _cash(interest)),
          ('Estimated cash required', _cash(equity)),
          ('Profit margin on resale', _pct(arv > 0 ? profit / arv * 100 : 0.0)),
        ];
      default:
        final base = _v('land') + _v('hard') + _v('soft');
        final contingency = base * _v('contingency') / 100;
        final total = base + contingency;
        final loan = total * _v('ltc') / 100;
        final equity = total - loan;
        final interestReserve =
            loan * (_v('c_rate') / 100) * (_v('c_months') / 12);
        return [
          ('Estimated total project cost', _cash(total)),
          ('Illustrative loan amount', _cash(loan)),
          ('Estimated equity contribution', _cash(equity)),
          ('Loan-to-cost assumption', _pct(_v('ltc'))),
          ('Estimated interest reserve', _cash(interestReserve)),
          (
            'Average monthly interest-only cost',
            _cash(_v('c_months') > 0 ? interestReserve / _v('c_months') : 0.0),
          ),
        ];
    }
  }

  String get _description => _tools[_selected].$3;

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Mortgage & real estate financing center',
      title: 'Model the numbers before you make your next property move.',
      subtitle:
          'Explore home-purchase payments, rental returns, DSCR, refinancing, renovation projects, and construction financing with interactive estimates. Adjust assumptions to see how the numbers change.',
      breadcrumb: 'Resources / Mortgage & Real Estate Tools',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: InvestorsBrand.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'CHOOSE A CALCULATOR',
                  style: TextStyle(
                    color: InvestorsBrand.burgundy,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 9,
                  runSpacing: 9,
                  children: List.generate(_tools.length, (index) {
                    final item = _tools[index];
                    return ChoiceChip(
                      selected: _selected == index,
                      avatar: Icon(item.$2, size: 17),
                      label: Text(item.$1),
                      selectedColor: InvestorsBrand.paleRed,
                      labelStyle: TextStyle(
                        color: _selected == index
                            ? InvestorsBrand.deepBurgundy
                            : InvestorsBrand.body,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) => setState(() => _selected = index),
                    );
                  }),
                ),
                const SizedBox(height: 22),
                Text(
                  _tools[_selected].$1,
                  style: const TextStyle(
                    color: InvestorsBrand.navy,
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _description,
                  style: const TextStyle(
                    color: InvestorsBrand.body,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 760
                        ? 3
                        : (constraints.maxWidth >= 480 ? 2 : 1);
                    final width =
                        (constraints.maxWidth - (columns - 1) * 14) / columns;
                    return Wrap(
                      spacing: 14,
                      runSpacing: 14,
                      children: _inputs()
                          .map((field) => SizedBox(width: width, child: field))
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: InvestorsBrand.navy,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'YOUR ESTIMATED RESULTS',
                        style: TextStyle(
                          color: Color(0xFFE0B4B6),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 700
                              ? 3
                              : (constraints.maxWidth >= 440 ? 2 : 1);
                          final width =
                              (constraints.maxWidth - (columns - 1) * 12) /
                              columns;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: _results()
                                .map(
                                  (entry) => Container(
                                    width: width,
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF20384B),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: const Color(0xFF405466),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.$1,
                                          style: const TextStyle(
                                            color: Color(0xFFD0DAE2),
                                            fontSize: 11,
                                            height: 1.4,
                                          ),
                                        ),
                                        const SizedBox(height: 7),
                                        Text(
                                          entry.$2,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 19,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/apply'),
                      icon: const Icon(Icons.send_rounded, size: 17),
                      label: const Text('Discuss a Financing Request'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: InvestorsBrand.burgundy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/contact'),
                      icon: const Icon(Icons.chat_bubble_outline, size: 17),
                      label: const Text('Contact ISL'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: InvestorsBrand.paleNavy,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: InvestorsBrand.burgundy,
                  size: 20,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Important: These calculators provide illustrative estimates only. They are not loan offers, rate quotes, prequalification, eligibility decisions, or approvals. Results depend on the assumptions entered and may exclude lender fees, taxes, insurance, reserves, escrow, prepayment terms, and other transaction-specific costs. DSCR definitions and underwriting treatment vary by program. Confirm all figures with qualified professionals and definitive loan documents.',
                    style: TextStyle(
                      color: InvestorsBrand.body,
                      fontSize: 11,
                      height: 1.65,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
