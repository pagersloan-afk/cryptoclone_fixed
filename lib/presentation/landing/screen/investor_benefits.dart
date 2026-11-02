import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class InvestorBenefitsPage extends StatelessWidget {
  const InvestorBenefitsPage({super.key});
  @override
  Widget build(BuildContext context) => InvestorsInteriorTemplate(
    eyebrow: 'Investor relations',
    title: 'A more informed relationship with investment opportunities.',
    subtitle: 'Explore the information investors should understand before reviewing a particular program, strategy or offering.',
    breadcrumb: 'Investment / Investor relations',
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InvestorsPublicSection(
          eyebrow: 'Investor experience',
          title: 'Clarity, documentation and informed decisions.',
          description: 'The right questions depend on the investment structure. ISL encourages prospective investors to review the governing documents and understand the economic, legal and operational terms before making a decision.',
          cards: [
            InvestorsPublicCardData(icon: Icons.menu_book_outlined, title: 'Clear program information', description: 'Understand the strategy, structure, investment objective and the role of each party.'),
            InvestorsPublicCardData(icon: Icons.fact_check_outlined, title: 'Defined eligibility', description: 'Confirm investor qualifications, subscription steps and required verification before proceeding.'),
            InvestorsPublicCardData(icon: Icons.receipt_long_outlined, title: 'Document-led decisions', description: 'Review offering documents, risk factors, fees, conflicts, liquidity and reporting terms.'),
          ],
        ),
        InvestorsPublicSection(
          eyebrow: 'Areas of interest',
          title: 'Passive programs and market-based exposure.',
          description: 'Depending on the specific opportunity, investment topics may include passive investment programs, trading, stocks, bonds and mutual funds. Each has different risks and should be evaluated on its own terms.',
          cards: [
            InvestorsPublicCardData(icon: Icons.account_balance_wallet_outlined, title: 'Passive investment', description: 'Review capital commitments, distribution terms if any, holding periods and liquidity restrictions.'),
            InvestorsPublicCardData(icon: Icons.candlestick_chart_rounded, title: 'Trading & stocks', description: 'Understand market risk, price volatility and the potential for loss.'),
            InvestorsPublicCardData(icon: Icons.account_balance_outlined, title: 'Bonds & funds', description: 'Assess issuer or fund-specific credit, interest-rate, market, expense and liquidity risks.'),
          ],
        ),
        InvestorsPublicDisclaimer(text: 'No investor benefit, return, distribution, capital protection or liquidity is promised by this page. Specific terms and availability, if any, are governed solely by the definitive documents for the relevant opportunity. Investments involve risk, including possible loss of principal.'),
        InvestorsPublicActionPanel(
          eyebrow: 'Investor enquiries',
          title: 'Start with the documentation and the questions that matter.',
          description: 'Contact ISL to ask about information available for a specific investment interest.',
          actionLabel: 'Investor Access',
          route: '/signin',
          secondaryLabel: 'Contact ISL',
          secondaryRoute: '/contact',
        ),
      ],
    ),
  );
}
