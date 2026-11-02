import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class RecentDealsPage extends StatelessWidget {
  const RecentDealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Selected transaction history',
      title: 'A look at the transaction examples in our site archive.',
      subtitle: 'The examples below are drawn from the existing Investors Solution LLC landing-page records. They illustrate a range of real-estate and bridge-financing transaction types; they are historical references, not current offers or promises of future results.',
      breadcrumb: 'Company / Recent Transactions',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'Property-backed transactions',
            title: 'Residential investment and rental-property examples.',
            description: 'The existing site archive identifies the following property-specific transactions.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.home_work_outlined,
                title: r'$722,000 · Fix & Flip',
                description: 'Westchester County, NY',
              ),
              InvestorsPublicCardData(
                icon: Icons.home_work_outlined,
                title: r'$716,000 · Fix & Flip',
                description: 'Fairfield County, CT',
              ),
              InvestorsPublicCardData(
                icon: Icons.apartment_rounded,
                title: r'$726,000 · DSCR Rental',
                description: 'Chemung County, NY',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'Bridge financing',
            title: 'Selected dated transaction records.',
            description: 'These bridge-loan amounts and date labels are reproduced from the existing site archive. Repeated transaction amounts are shown as individual historical entries where the archive lists separate dates.',
            dark: true,
            cards: [
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$360,000 · Bridge Loan', description: 'DOW · 6.6.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$357,000 · Bridge Loan', description: 'DOW · 5.30.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$357,000 · Bridge Loan', description: 'DOW · 5.23.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$358,000 · Bridge Loan', description: 'DOW · 5.16.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$356,000 · Bridge Loan', description: 'DOW · 5.10.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$357,000 · Bridge Loan', description: 'DOW · 5.4.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$355,000 · Bridge Loan', description: 'DOW · 4.25.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$912,000 · Bridge Loan', description: 'DOW · 4.19.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$1,068,000 · Bridge Loan', description: 'DOW · 4.11.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$774,000 · Bridge Loan', description: 'DOW · 3.25.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 3.16.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 3.8.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 3.1.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 2.21.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 2.7.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 2.1.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 1.17.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 1.10.25'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 12.20.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 12.13.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 12.6.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 11.22.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 11.08.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 11.01.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 10.18.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 09.27.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 09.20.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 09.06.24'),
              InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: r'$450,000 · Bridge Loan', description: 'DOW · 08.30.24'),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'Transaction examples are historical information reproduced from the existing site materials. They do not establish current loan terms, underwriting criteria, availability, approval standards, or expected outcomes. Past transactions are not a guarantee of future results.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'Discuss a transaction',
            title: 'Every project has its own facts, structure, and risks.',
            description: 'If you have a financing request, share the property, project stage, amount sought, and intended repayment or exit strategy.',
            actionLabel: 'Submit a Financing Request',
            route: '/apply',
            secondaryLabel: 'Contact ISL',
            secondaryRoute: '/contact',
          ),
        ],
      ),
    );
  }
}
