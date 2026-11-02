import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class EntertainmentFilmPage extends StatelessWidget {
  const EntertainmentFilmPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Entertainment and project finance',
      title: 'Capital conversations for projects built around rights, contracts, and execution.',
      subtitle: 'Entertainment projects have distinct production schedules, counterparties, rights, revenue assumptions, and delivery risks. ISL considers financing opportunities across film, television, music, media, live events, licensing, and other project-backed situations on a case-by-case basis.',
      breadcrumb: 'Financing / Entertainment & Film',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'Project categories',
            title: 'Understand the project before structuring the capital.',
            description: 'The firm’s stated project-finance interests include entertainment and media opportunities supported by a defined project, rights position, contracts, or other relevant transaction fundamentals.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.movie_creation_outlined,
                title: 'Film and television',
                description: 'Production and selected distribution-backed opportunities where the project package, rights position, budget, schedule, and counterparties can be evaluated.',
              ),
              InvestorsPublicCardData(
                icon: Icons.headset,
                title: 'Music and media',
                description: 'Selected music, media, licensing, and rights-related projects with a clear description of ownership, contractual relationships, and potential revenue sources.',
              ),
              InvestorsPublicCardData(
                icon: Icons.pending_actions,
                title: 'Live events and special projects',
                description: 'Project-based opportunities that may involve event production, contracted revenues, licensing, or other documented commercial arrangements.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'What supports a credible proposal',
            title: 'Rights, counterparties, budget, and recoupment must connect.',
            description: 'A project proposal should make it possible to understand who controls the relevant rights, who is obligated to perform, how funds will be used, and how the proposed capital is expected to be repaid or recouped.',
            dark: true,
            cards: [
              InvestorsPublicCardData(
                icon: Icons.verified_user_outlined,
                title: 'Rights and ownership',
                description: 'Rights chain, ownership or control, licenses, releases, clearances, and any restrictions that may affect exploitation of the project.',
              ),
              InvestorsPublicCardData(
                icon: Icons.attach_money,
                title: 'Budget and use of funds',
                description: 'Detailed budget, production or event schedule, committed capital, outstanding funding needs, contingency, and supporting cost information.',
              ),
              InvestorsPublicCardData(
                icon: Icons.handshake_outlined,
                title: 'Contracts and recoupment',
                description: 'Distribution, sales, talent, venue, licensing, or other material agreements, together with the proposed repayment or recoupment waterfall.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'Review sequence',
            title: 'A project-specific process—not a one-size-fits-all formula.',
            description: 'The scope of diligence depends on the project type, stage, rights, contracts, counterparties, and capital structure.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.description_outlined,
                title: '01 — Submit a project brief',
                description: 'Summarize the project, parties, rights, budget, schedule, amount requested, and the purpose of the capital.',
              ),
              InvestorsPublicCardData(
                icon: Icons.search_rounded,
                title: '02 — Review supporting materials',
                description: 'If the opportunity warrants further consideration, provide the contracts, rights documentation, budget, financial assumptions, and other requested diligence.',
              ),
              InvestorsPublicCardData(
                icon: Icons.account_balance_outlined,
                title: '03 — Consider structure',
                description: 'Any proposed structure is evaluated against the project risks, available documentation, repayment sources, and required approvals.',
              ),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'Entertainment and project-finance opportunities are considered individually and may not be available for every project or jurisdiction. No funding, distribution, revenue, return, or recoupment is guaranteed. Any transaction requires due diligence, applicable approvals, and definitive written agreements.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'Have an entertainment or media project?',
            title: 'Start with the rights, the budget, and the commercial plan.',
            description: 'Share a short project summary and identify the documents available for review.',
            actionLabel: 'Submit Project Details',
            route: '/apply',
            secondaryLabel: 'Contact ISL',
            secondaryRoute: '/contact',
          ),
        ],
      ),
    );
  }
}
