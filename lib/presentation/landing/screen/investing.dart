import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class InvestingWealthPage extends StatelessWidget {
  const InvestingWealthPage({super.key});
  @override
  Widget build(BuildContext context) => InvestorsInteriorTemplate(
      showContactNavigation: true,
eyebrow: 'Investment programs • Markets • Wealth',
    title: 'Explore investment approaches with a clear view of risk and structure.',
    subtitle: 'Investors Solution’s investment information spans passive investment interests and market-based strategies, including trading, stocks, bonds and mutual-fund-related opportunities.',
    breadcrumb: 'Investment / Overview',
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InvestorsPublicSection(
          eyebrow: 'Investment areas',
          title: 'Different approaches. Different risk profiles.',
          description: 'Investment products and strategies are not interchangeable. Before participating, understand the underlying assets, investment objective, time horizon, liquidity, fees, eligibility and the possibility of loss.',
          cards: [
            InvestorsPublicCardData(icon: Icons.account_balance_wallet_outlined, title: 'Passive investment programs', description: 'Review program structure, investor eligibility, capital commitment, distributions if any, liquidity provisions and governing documents.'),
            InvestorsPublicCardData(icon: Icons.candlestick_chart_rounded, title: 'Trading strategies', description: 'Market-based approaches can involve volatility, timing risk, leverage or rapid changes in value. No trading outcome or return is guaranteed.'),
            InvestorsPublicCardData(icon: Icons.show_chart_rounded, title: 'Stocks & equities', description: 'Equity investments represent exposure to companies and can rise or fall in value, including the risk of losing invested capital.'),
            InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: 'Bonds & fixed income', description: 'Fixed-income investments carry interest-rate, credit, inflation, liquidity and issuer risks.'),
            InvestorsPublicCardData(icon: Icons.pie_chart_outline_rounded, title: 'Mutual funds', description: 'Pooled investment vehicles have distinct objectives, holdings, fees and risk disclosures that should be reviewed in their offering materials.'),
          ],
        ),
        InvestorsPublicSection(
          eyebrow: 'Before you invest',
          title: 'Understand the terms before making a commitment.',
          description: 'The public website is an introduction—not a substitute for the definitive documents governing a specific opportunity.',
          cards: [
            InvestorsPublicCardData(icon: Icons.rule_folder_outlined, title: 'Structure & eligibility', description: 'Confirm the legal structure, investor qualifications, subscription process and minimum commitment, if any.'),
            InvestorsPublicCardData(icon: Icons.receipt_long_outlined, title: 'Fees & liquidity', description: 'Review all fees, expenses, withdrawal rights, lockups, transfer restrictions and liquidity limitations.'),
            InvestorsPublicCardData(icon: Icons.warning_amber_rounded, title: 'Risk & performance', description: 'Review risk factors, conflicts, valuation methods and any performance information with its assumptions and limitations.'),
          ],
        ),
        InvestorsPublicDisclaimer(text: 'Investments involve risk, including possible loss of principal. Past performance, if presented in approved offering materials, is not a guarantee of future results. This website does not establish investment minimums, returns, fees, liquidity terms or availability. Those details, if applicable, are stated only in the definitive documents for the relevant offering. Nothing here is individualized investment advice or an offer to sell securities.'),
        InvestorsPublicActionPanel(
          eyebrow: 'Investor information',
          title: 'Request the materials relevant to the opportunity you are considering.',
          description: 'Speak with the firm to understand what information is available and which eligibility and documentation requirements may apply.',
          actionLabel: 'Investor Access',
          route: '/signin',
          secondaryLabel: 'Contact ISL',
          secondaryRoute: '/contact',
        ),
      ],
    ),
  );
}
