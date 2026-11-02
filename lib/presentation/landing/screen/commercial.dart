import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class CommercialPage extends StatelessWidget {
  const CommercialPage({super.key});
  @override
  Widget build(BuildContext context) => InvestorsInteriorTemplate(
    showContactNavigation: true,
    eyebrow: 'Private credit • Real estate finance',
    title:
        'Commercial real estate financing built around the asset and the plan.',
    subtitle:
        'ISL evaluates collateral-driven real estate transactions, including acquisitions, bridge financing, construction, renovation, refinance and hospitality projects.',
    breadcrumb: 'Financing / Commercial real estate',
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InvestorsPublicMetrics(),
        SizedBox(height: 28),
        InvestorsPublicSection(
          eyebrow: 'Property strategies',
          title: 'Capital for the full property lifecycle.',
          description:
              'Financing structures depend on the property, sponsor, leverage, collateral, project status and repayment or exit strategy.',
          cards: [
            InvestorsPublicCardData(
              icon: Icons.key_rounded,
              title: 'Acquisition & bridge',
              description:
                  'Purchase financing and short-term capital for transactions where timing or structure requires a private-credit approach.',
            ),
            InvestorsPublicCardData(
              icon: Icons.construction_rounded,
              title: 'Construction & development',
              description:
                  'Construction, completion, renovation, improvement and conversion financing, including certain stalled or partially completed projects.',
            ),
            InvestorsPublicCardData(
              icon: Icons.home_work_outlined,
              title: 'Investment property',
              description:
                  'Buy-and-hold, cash-out refinance, multifamily, mixed-use, small commercial and land transactions.',
            ),
            InvestorsPublicCardData(
              icon: Icons.hotel_outlined,
              title: 'Hospitality',
              description:
                  'Bed-and-breakfasts, boutique hotels, short-term rental portfolios and hospitality conversions.',
            ),
            InvestorsPublicCardData(
              icon: Icons.flip_camera_android_outlined,
              title: 'Fix & flip',
              description:
                  'Acquisition and improvement financing for eligible residential or small commercial repositioning projects.',
            ),
            InvestorsPublicCardData(
              icon: Icons.landscape_outlined,
              title: 'Land & special assets',
              description:
                  'Land acquisition and other real-estate-secured opportunities, subject to collateral review and underwriting.',
            ),
          ],
        ),
        InvestorsPublicSection(
          eyebrow: 'What helps a transaction',
          title: 'A clear asset story and a credible path to repayment.',
          description:
              'ISL’s overview identifies strong underlying collateral, meaningful sponsor equity or capitalization, a clear exit strategy and experienced ownership or qualified guarantors as positive transaction characteristics.',
          cards: [
            InvestorsPublicCardData(
              icon: Icons.domain_outlined,
              title: 'Property & valuation',
              description:
                  'Property type, location, current basis, purchase price, current value and projected value.',
            ),
            InvestorsPublicCardData(
              icon: Icons.account_balance_outlined,
              title: 'Capital structure',
              description:
                  'Requested loan amount, existing debt, sponsor equity and construction or improvement budget.',
            ),
            InvestorsPublicCardData(
              icon: Icons.route_outlined,
              title: 'Repayment & experience',
              description:
                  'Borrower background, ownership experience, guarantor support and proposed repayment or exit strategy.',
            ),
          ],
        ),
        InvestorsPublicDisclaimer(
          text:
              'General parameters: loan amounts may range from \$100,000 to \$50,000,000+; rates from 8.49%+; terms up to 25 years depending on program. No prepayment penalty is stated in the program overview. All terms are transaction-dependent and subject to underwriting, verification and final credit approval.',
        ),
        InvestorsPublicActionPanel(
          eyebrow: 'Submit a preliminary transaction',
          title: 'Start with the property and the numbers.',
          description:
              'A brief deal summary can help ISL identify the appropriate review path. Additional documents may be requested as diligence progresses.',
          actionLabel: 'Begin Loan Application',
          route: '/apply',
          secondaryLabel: 'Speak with ISL',
          secondaryRoute: '/contact',
        ),
      ],
    ),
  );
}
