import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class BusinessPage extends StatelessWidget {
  const BusinessPage({super.key});
  @override
  Widget build(BuildContext context) => InvestorsInteriorTemplate(
      showContactNavigation: true,
eyebrow: 'Business & commercial lending',
    title: 'Financing for businesses navigating growth, transition or pressure.',
    subtitle: 'ISL considers working capital and commercial financing requests across established businesses, selected startups with strong support, and companies seeking to restructure existing obligations.',
    breadcrumb: 'Financing / Business',
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InvestorsPublicSection(
          eyebrow: 'Business financing',
          title: 'Solutions for operating needs and strategic priorities.',
          description: 'The program overview identifies the following business and commercial lending purposes. Structure and availability depend on the company, collateral, cash flow, guarantor support and underwriting.',
          cards: [
            InvestorsPublicCardData(icon: Icons.waterfall_chart_rounded, title: 'Working capital', description: 'Capital for eligible operating needs, liquidity requirements and business continuity.'),
            InvestorsPublicCardData(icon: Icons.credit_score_rounded, title: 'Debt & MCA consolidation', description: 'Review of existing commercial obligations, including merchant cash advance consolidation or restructuring requests.'),
            InvestorsPublicCardData(icon: Icons.precision_manufacturing_outlined, title: 'Equipment & inventory', description: 'Financing consideration for equipment purchases, inventory requirements and related business assets.'),
            InvestorsPublicCardData(icon: Icons.trending_up_rounded, title: 'Expansion capital', description: 'Capital for qualified expansion plans, new locations, capacity and business development.'),
            InvestorsPublicCardData(icon: Icons.receipt_long_outlined, title: 'Contract-backed financing', description: 'Transactions supported by eligible contracts, purchase orders or other documented revenue sources.'),
            InvestorsPublicCardData(icon: Icons.storefront_outlined, title: 'Franchise & retail', description: 'Financing consideration for qualified franchise operators and retail businesses.'),
          ],
        ),
        InvestorsPublicSection(
          eyebrow: 'Borrower profile',
          title: 'Support and documentation matter.',
          description: 'ISL may consider established businesses, high-revenue companies with cash-flow volatility, and startups where strong guarantors, collateral or contract-backed revenue support the request.',
          cards: [
            InvestorsPublicCardData(icon: Icons.verified_user_outlined, title: 'Guarantor strength', description: 'A strong personal guarantor may support a startup request, subject to full review.'),
            InvestorsPublicCardData(icon: Icons.inventory_2_outlined, title: 'Collateral support', description: 'Real estate, equipment or eligible project rights may be considered as collateral.'),
            InvestorsPublicCardData(icon: Icons.description_outlined, title: 'Business fundamentals', description: 'A clear business plan, financial projections and documented revenue or contracts help inform the review.'),
          ],
        ),
        InvestorsPublicDisclaimer(text: 'ISL does not fund unsecured startup loans, according to the program overview. All business financing is subject to underwriting, verification, collateral and guarantor review where applicable, and final credit approval.'),
        InvestorsPublicActionPanel(
          eyebrow: 'Business financing inquiry',
          title: 'Tell us what the business needs to accomplish.',
          description: 'Share the funding purpose, amount requested, business background, existing obligations, collateral and proposed repayment source.',
          actionLabel: 'Start a Financing Request',
          route: '/apply',
          secondaryLabel: 'Contact ISL',
          secondaryRoute: '/contact',
        ),
      ],
    ),
  );
}
