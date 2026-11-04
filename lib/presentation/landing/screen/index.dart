import 'package:flutter/material.dart';
import '../../shared/templates/investors_landing_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsLandingTemplate(
      eyebrow: 'Private credit • Structured finance • Investment opportunities',
      headline: 'Capital for real-world projects. A broader view of investing.',
      description:
          'Investors Solution LLC is a New York-based private credit firm working across real estate, business, entertainment, and structured-finance opportunities. Alongside financing, ISL also participates in investment activities that include passive investment opportunities and market-related investments such as stocks, bonds, and funds. Each opportunity has its own structure, risks, and governing documentation.',
      primaryActionLabel: 'Discuss a Financing Request',
      primaryActionRoute: '/apply',
      secondaryActionLabel: 'Explore Investment Information',
      secondaryActionRoute: '/investing',
      heroVisual: const _HomeHeroPanel(),
      sections: [
        InvestorsPublicSection(
          eyebrow: 'How we are positioned',
          title:
              'Two connected perspectives: financing opportunities and investment interests.',
          description:
              'Our public-facing work spans capital for borrowers and sponsors, as well as information about investment pathways. We distinguish a financing inquiry from an investment decision, and we expect each opportunity to be evaluated on its own terms.',
          cards: [
            InvestorsPublicCardData(
              icon: Icons.account_balance_outlined,
              title: 'Private credit and structured finance',
              description:
                  'Review property-backed, commercial, bridge, construction, and project-based financing requests with attention to collateral, capitalization, repayment strategy, and execution.',
            ),
            InvestorsPublicCardData(
              icon: Icons.savings,
              title: 'Passive investment opportunities',
              description:
                  'Explore investment programs where available, with attention to the structure, eligibility, risk, liquidity, and governing documents for each opportunity.',
            ),
            InvestorsPublicCardData(
              icon: Icons.show_chart_rounded,
              title: 'Markets, stocks, bonds and funds',
              description:
                  'Understand the characteristics and risks of equity, fixed-income, pooled-fund, and market-related strategies. Availability and participation depend on the applicable structure and documentation.',
            ),
          ],
        ),
        InvestorsPublicSection(
          eyebrow: 'Investment pathways',
          title:
              'Investment information deserves the same discipline as financing.',
          description:
              'Our investment activities include passive investment opportunities and market-related investments such as stocks, bonds, mutual funds, and market strategies. These are different types of exposure, with different risk, liquidity, and time-horizon considerations. No return or income stream should be assumed.',
          dark: true,
          cards: [
            InvestorsPublicCardData(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Passive investment programs',
              description:
                  'Review the source of potential income, the investment structure, holding period, eligibility, liquidity limitations, fees, and the risks described in the governing documents.',
            ),
            InvestorsPublicCardData(
              icon: Icons.candlestick_chart_rounded,
              title: 'Stocks and market exposure',
              description:
                  'Equity investments can fluctuate in value and may result in partial or total loss. Market exposure should be assessed in light of risk tolerance and the relevant product information.',
            ),
            InvestorsPublicCardData(
              icon: Icons.pie_chart_outline_rounded,
              title: 'Bonds and pooled funds',
              description:
                  'Fixed-income and pooled investment products have distinct credit, interest-rate, market, liquidity, and management risks. Review the relevant materials before participating.',
            ),
          ],
          trailing: _InvestmentLinks(),
        ),
        InvestorsPublicSection(
          eyebrow: 'Financing capabilities',
          title:
              'Capital solutions across property, business, and project needs.',
          description:
              'ISL reviews financing requests that may require a thoughtful structure around the asset, sponsor, capitalization, repayment source, and transaction timeline.',
          cards: [
            InvestorsPublicCardData(
              icon: Icons.apartment_rounded,
              title: 'Commercial real estate',
              description:
                  'Acquisition, bridge, fix-and-flip, buy-and-hold, refinance, land, construction, development, renovation, conversion, and selected hospitality transactions.',
            ),
            InvestorsPublicCardData(
              icon: Icons.business_center_rounded,
              title: 'Business and commercial lending',
              description:
                  'Working capital, MCA consolidation, equipment, expansion, inventory, contract-backed, franchise, and retail financing requests.',
            ),
            InvestorsPublicCardData(
              icon: Icons.movie_creation_outlined,
              title: 'Entertainment and project finance',
              description:
                  'Film and television, distribution-backed opportunities, music and media projects, live events, licensing, and project-rights monetization.',
            ),
          ],
        ),
        InvestorsPublicSection(
          eyebrow: 'Mortgage and property planning tools',
          title: 'Explore the numbers behind your next property decision.',
          description:
              'Use interactive estimators to model a home purchase, rental property, DSCR scenario, refinance, fix-and-flip project, or construction budget. Results are illustrative and are not loan offers or approvals.',
          cards: [
            InvestorsPublicCardData(
              icon: Icons.home_work_outlined,
              title: 'Home purchase and refinance',
              description:
                  'Estimate principal, interest, taxes, insurance, monthly payments, and potential refinance savings.',
            ),
            InvestorsPublicCardData(
              icon: Icons.apartment_rounded,
              title: 'Rental and DSCR analysis',
              description:
                  'Explore projected rental cash flow, cap rate, cash-on-cash return, and debt service coverage.',
            ),
            InvestorsPublicCardData(
              icon: Icons.construction_outlined,
              title: 'Project financing',
              description:
                  'Model fix-and-flip costs, resale assumptions, construction budgets, leverage, and equity needs.',
            ),
          ],
          trailing: Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/mortgage-tools'),
              icon: const Icon(Icons.calculate_outlined),
              label: const Text('Explore Mortgage & Real Estate Tools'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF970F14),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
              ),
            ),
          ),
        ),
        InvestorsPublicSection(
          eyebrow: 'How we evaluate',
          title:
              'A considered review from first conversation to definitive terms.',
          description:
              'A preliminary discussion helps identify the appropriate pathway. Additional information and diligence are requested as appropriate; an inquiry does not constitute an approval, offer, or commitment.',
          cards: [
            InvestorsPublicCardData(
              icon: Icons.assignment_outlined,
              title: '01 — Understand the objective',
              description:
                  'Clarify the project or investment interest, amount or participation sought, time horizon, and intended use or purpose.',
            ),
            InvestorsPublicCardData(
              icon: Icons.fact_check_outlined,
              title: '02 — Review the facts and risks',
              description:
                  'Consider the relevant asset, sponsor, documentation, structure, repayment or return assumptions, and material risks.',
            ),
            InvestorsPublicCardData(
              icon: Icons.handshake_outlined,
              title: '03 — Rely on definitive documents',
              description:
                  'Any transaction or investment participation proceeds only through applicable approvals and definitive written agreements or offering documents.',
            ),
          ],
        ),
        InvestorsPublicDisclaimer(
          text:
              'Financing parameters are general and indicative. All financing is subject to underwriting, verification, due diligence, available capital, and final credit approval. Investment products and opportunities involve risk, including possible loss of principal; income, liquidity, and returns are not guaranteed. This website is informational only and does not replace definitive offering documents or individualized professional advice.',
        ),
        InvestorsPublicActionPanel(
          eyebrow: 'Choose your next step',
          title:
              'Whether you are seeking capital or exploring an investment, start with the facts.',
          description:
              'Borrowers, sponsors, business owners, and prospective investors can contact ISL to identify the appropriate information and next step.',
          actionLabel: 'Discuss Financing',
          route: '/apply',
          secondaryLabel: 'Explore Investing',
          secondaryRoute: '/investing',
        ),
      ],
    );
  }
}

class _HomeHeroPanel extends StatelessWidget {
  const _HomeHeroPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: .18)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.account_balance_rounded,
            color: Color(0xFFE0B4B6),
            size: 34,
          ),
          SizedBox(height: 24),
          Text(
            'Capital, structure, and investment perspective',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Private credit • Structured finance • Investment opportunities',
            style: TextStyle(
              color: Color(0xFFD6DEE5),
              fontSize: 12,
              height: 1.8,
            ),
          ),
          SizedBox(height: 24),
          Divider(color: Color(0x554F687B)),
          SizedBox(height: 14),
          Text(
            'SOUTHAMPTON, NY  •  BROOKLYN, NY',
            style: TextStyle(
              color: Color(0xFFE0B4B6),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _InvestmentLinks extends StatelessWidget {
  const _InvestmentLinks();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 10,
      children: [
        OutlinedButton.icon(
          onPressed: () => Navigator.pushNamed(context, '/investing'),
          icon: const Icon(Icons.trending_up_rounded),
          label: const Text('Explore Investment Information'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFF8798A5)),
          ),
        ),
        OutlinedButton.icon(
          onPressed: () => Navigator.pushNamed(context, '/mutual-funds'),
          icon: const Icon(Icons.pie_chart_outline_rounded),
          label: const Text('Mutual Fund Information'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFF8798A5)),
          ),
        ),
      ],
    );
  }
}
