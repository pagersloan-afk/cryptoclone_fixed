import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class MutualFundsPage extends StatelessWidget {
  const MutualFundsPage({super.key});
  @override
  Widget build(BuildContext context) => InvestorsInteriorTemplate(
    eyebrow: 'Mutual funds • Public markets',
    title: 'Understand the fund before you evaluate the investment.',
    subtitle: 'Mutual funds pool investor capital and follow a stated investment objective. Each fund has its own holdings, costs, risks and governing documents.',
    breadcrumb: 'Investment / Mutual funds',
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InvestorsPublicSection(
          eyebrow: 'Fund due diligence',
          title: 'Review the details that shape an investment.',
          description: 'Do not rely on a headline, chart or summary alone. Read the current prospectus and other applicable documents for the specific fund under consideration.',
          cards: [
            InvestorsPublicCardData(icon: Icons.track_changes_outlined, title: 'Objective & strategy', description: 'Understand what the fund seeks to achieve, how it invests and the benchmark or strategy it follows.'),
            InvestorsPublicCardData(icon: Icons.pie_chart_outline_rounded, title: 'Holdings & exposure', description: 'Review asset allocation, concentration, sector exposure, geographic exposure and use of derivatives where applicable.'),
            InvestorsPublicCardData(icon: Icons.payments_outlined, title: 'Fees & expenses', description: 'Consider management fees, operating expenses, sales charges and transaction costs where applicable.'),
            InvestorsPublicCardData(icon: Icons.show_chart_rounded, title: 'Performance context', description: 'Evaluate returns over appropriate periods alongside volatility, drawdowns, benchmarks and the fact that past performance does not predict future results.'),
            InvestorsPublicCardData(icon: Icons.lock_clock_outlined, title: 'Liquidity & dealing', description: 'Confirm purchase, redemption, settlement and any restrictions or fees in the fund’s current documents.'),
            InvestorsPublicCardData(icon: Icons.shield_outlined, title: 'Risk disclosures', description: 'Review market, interest-rate, credit, liquidity, inflation and other risks relevant to the fund.'),
          ],
        ),
        InvestorsPublicDisclaimer(text: 'This page is educational and does not identify a specific mutual fund, provide fund performance data, or constitute an offer, recommendation or investment advice. Fund availability, fees, minimums, liquidity, risks and eligibility must be confirmed in the current official fund documents. Investment value can decline and investors may lose principal.'),
        InvestorsPublicActionPanel(
          eyebrow: 'Investment information',
          title: 'Ask for the current materials before evaluating a fund.',
          description: 'Any specific product information should be reviewed against its official and current documents.',
          actionLabel: 'Investor Access',
          route: '/signin',
          secondaryLabel: 'Contact ISL',
          secondaryRoute: '/contact',
        ),
      ],
    ),
  );
}
