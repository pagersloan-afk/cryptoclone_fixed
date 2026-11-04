import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      showContactNavigation: true,
eyebrow: 'About Investors Solution LLC',
      title: 'A capital and investment firm focused on thoughtful structures and real-world opportunities.',
      subtitle: 'Investors Solution LLC is a New York-based firm working across private credit, structured finance, and investment activities. Our interests span real estate, commercial ventures, entertainment, passive investment opportunities, and market investments such as stocks, bonds, and funds. We approach each opportunity by considering its underlying assets, structure, participants, and risks.',
      breadcrumb: 'Company / About ISL',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'Who we are',
            title: 'More than a financing desk: a firm with a broader capital perspective.',
            description: 'ISL works across private credit and investment-related opportunities. We engage with borrowers, property owners, developers, business owners, project sponsors, and prospective investors. The common thread is a focus on understanding the opportunity, the parties involved, the capital structure, and the risks before moving forward.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.account_balance_outlined,
                title: 'Private credit',
                description: 'We review collateral-driven financing needs across real estate, business, and selected project-based transactions.',
              ),
              InvestorsPublicCardData(
                icon: Icons.movie_creation_outlined,
                title: 'Structured and project finance',
                description: 'We consider opportunities where the asset, contracts, rights, capitalization, and repayment or exit strategy need to be assessed together.',
              ),
              InvestorsPublicCardData(
                icon: Icons.show_chart_rounded,
                title: 'Investment interests',
                description: 'Our investment activities include passive investment opportunities, stocks, bonds, mutual funds, and market strategies, each subject to its own structure, eligibility, and risks.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'What guides our work',
            title: 'Clarity, diligence, and alignment matter at every stage.',
            description: 'We believe credible capital conversations begin with clear information. A strong proposal explains what is being financed or considered, who is responsible, how the structure works, what could go wrong, and where repayment or value is expected to come from.',
            dark: true,
            cards: [
              InvestorsPublicCardData(
                icon: Icons.search_rounded,
                title: 'Understand the fundamentals',
                description: 'Start with the asset or opportunity, the people involved, the purpose of capital, and the supporting facts.',
              ),
              InvestorsPublicCardData(
                icon: Icons.balance_rounded,
                title: 'Evaluate risk and structure',
                description: 'Consider collateral, capitalization, contracts, cash flow, repayment or exit strategy, eligibility, and material risks.',
              ),
              InvestorsPublicCardData(
                icon: Icons.fact_check_outlined,
                title: 'Communicate the next step',
                description: 'Identify what is known, what still needs to be verified, which documents apply, and whether a transaction can proceed.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'Who we work with',
            title: 'Relationships across the capital and project lifecycle.',
            description: 'ISL welcomes preliminary conversations with people and organizations who can clearly describe their financing or investment objective.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.home_work_outlined,
                title: 'Property owners and developers',
                description: 'Real estate investors, sponsors, builders, and developers working on acquisition, rental, renovation, construction, or repositioning.',
              ),
              InvestorsPublicCardData(
                icon: Icons.business_center,
                title: 'Businesses and project sponsors',
                description: 'Operating companies, entrepreneurs, production teams, and sponsors with a defined commercial or project-backed capital need.',
              ),
              InvestorsPublicCardData(
                icon: Icons.people,
                title: 'Investors and referral partners',
                description: 'Prospective investors and professional partners seeking information about relevant programs, structures, and transaction pathways.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'How we engage',
            title: 'A clear process without shortcuts or assumptions.',
            description: 'The first conversation is an opportunity to understand the objective and determine what information is needed. Further review may involve documentation, verification, diligence, and approvals. No inquiry alone creates a lending commitment or investment offer.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.mail_outline,
                title: 'Listen and define the objective',
                description: 'Understand the request, the parties, the timing, and the intended outcome.',
              ),
              InvestorsPublicCardData(
                icon: Icons.folder_special,
                title: 'Review the supporting information',
                description: 'Request and assess the materials relevant to the asset, project, financing, or investment pathway.',
              ),
              InvestorsPublicCardData(
                icon: Icons.description_outlined,
                title: 'Proceed on written terms',
                description: 'Any next stage depends on suitability, required approvals, and the applicable definitive agreements or offering documents.',
              ),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'Information on this website is general and does not constitute a commitment to lend, an offer to sell securities, a solicitation to buy securities, or individualized investment, legal, tax, or financial advice. Investment opportunities involve risk, including possible loss of principal; income, liquidity, and returns are not guaranteed. Any offering or transaction is governed by its definitive documents and applicable law.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'Start a conversation',
            title: 'Tell us what you are building, financing, or exploring.',
            description: 'We welcome preliminary inquiries from borrowers, sponsors, businesses, investors, and professional partners.',
            actionLabel: 'Contact Investors Solution',
            route: '/contact',
            secondaryLabel: 'Explore Investment Information',
            secondaryRoute: '/investing',
          ),
        ],
      ),
    );
  }
}
