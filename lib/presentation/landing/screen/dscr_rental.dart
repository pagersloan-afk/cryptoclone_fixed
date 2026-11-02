import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class DscrRentalPage extends StatelessWidget {
  const DscrRentalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Rental property financing',
      title: 'Evaluate the rental property on its own financial performance.',
      subtitle: 'Debt Service Coverage Ratio (DSCR) financing focuses on the relationship between a property’s qualifying income and its debt obligations. For real estate investors, this can provide a property-centered way to discuss financing for an income-producing asset.',
      breadcrumb: 'Financing / DSCR Rental',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'Understand the approach',
            title: 'What DSCR is designed to measure.',
            description: 'A DSCR calculation compares qualifying property income with the debt service associated with the proposed financing. The calculation method, eligible income, expense treatment, and required coverage can vary by program. A ratio by itself does not determine approval.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.home_work_outlined,
                title: 'Property income',
                description: 'Review the rent roll, executed leases, rental history, and other income documentation accepted for the property and program.',
              ),
              InvestorsPublicCardData(
                icon: Icons.assessment,
                title: 'Operating picture',
                description: 'Consider taxes, insurance, association charges, maintenance assumptions, vacancy, and other expenses relevant to the underwriting method.',
              ),
              InvestorsPublicCardData(
                icon: Icons.payments_outlined,
                title: 'Debt service',
                description: 'Compare qualifying income with the proposed principal, interest, taxes, insurance, and other obligations included in the program calculation.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'Property and sponsor review',
            title: 'A complete rental-property picture matters.',
            description: 'The review may extend beyond the DSCR calculation to the property, ownership, borrower or sponsor, requested leverage, reserves, and the proposed exit or hold strategy.',
            dark: true,
            cards: [
              InvestorsPublicCardData(
                icon: Icons.key_rounded,
                title: 'Asset and occupancy',
                description: 'Property type, location, condition, unit mix, occupancy, lease status, and whether the rental model is long-term or short-term.',
              ),
              InvestorsPublicCardData(
                icon: Icons.folder_special,
                title: 'Supporting records',
                description: 'Potential items include a rent roll, leases, operating statements, tax and insurance information, valuation details, and current debt information.',
              ),
              InvestorsPublicCardData(
                icon: Icons.person,
                title: 'Borrower and reserves',
                description: 'Ownership structure, relevant experience, available equity, liquidity, and other requested borrower information may form part of the review.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'From inquiry to review',
            title: 'A transparent sequence for assessing the property.',
            description: 'The initial discussion identifies the asset and financing objective. Further diligence determines whether a request can move forward and what program conditions may apply.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.location_on_outlined,
                title: '01 — Share the property',
                description: 'Provide the address, property type, ownership status, occupancy, rent information, and requested financing amount.',
              ),
              InvestorsPublicCardData(
                icon: Icons.analytics,
                title: '02 — Review the numbers',
                description: 'The team reviews the available income and expense information together with valuation, debt, sponsor, and transaction details.',
              ),
              InvestorsPublicCardData(
                icon: Icons.fact_check_outlined,
                title: '03 — Confirm the next step',
                description: 'If the request is suitable for further consideration, the team outlines additional diligence and documentation requirements.',
              ),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'A DSCR calculation is one part of a financing review and is not a promise of approval. No particular ratio, leverage level, rate, term, or closing timeline is guaranteed. Eligibility and terms depend on the property, program, documentation, underwriting, and final written approval.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'For rental-property owners and investors',
            title: 'Let’s review the property, not just the headline numbers.',
            description: 'Send a brief property summary and the rental information currently available.',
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
