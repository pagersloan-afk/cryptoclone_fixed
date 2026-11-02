import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class NewConstructionPage extends StatelessWidget {
  const NewConstructionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Construction and development finance',
      title: 'Structure the capital around the site, the build, and the plan.',
      subtitle: 'Ground-up construction and development projects bring together land, approvals, design, contractors, budgets, timing, and an eventual exit. ISL considers the project as a whole, including its stage of completion and the risks that could affect delivery.',
      breadcrumb: 'Financing / New Construction',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'Development opportunities',
            title: 'Financing discussions for projects at different stages.',
            description: 'The firm’s financing scope includes land, construction and development, renovation or conversion, and selected stalled or partially completed projects. Each opportunity is considered individually; not every project or location will fit a program.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.landscape_outlined,
                title: 'Land and site acquisition',
                description: 'Discuss site control, purchase terms, zoning context, access, utilities, and the intended development plan.',
              ),
              InvestorsPublicCardData(
                icon: Icons.apartment_rounded,
                title: 'Ground-up construction',
                description: 'Present the project concept, plans, budget, contractor team, schedule, required approvals, and expected completion strategy.',
              ),
              InvestorsPublicCardData(
                icon: Icons.construction_rounded,
                title: 'Completion and repositioning',
                description: 'Explain the current stage, remaining work, cost to complete, existing obligations, and the path to stabilization or exit.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'The development review',
            title: 'The plan must be supported by documents and a capable team.',
            description: 'A construction budget is only one part of the picture. The review may consider the site, project readiness, sponsor capacity, capital stack, contingency, and the assumptions behind the completion and exit plan.',
            dark: true,
            cards: [
              InvestorsPublicCardData(
                icon: Icons.location_on_outlined,
                title: 'Site and approvals',
                description: 'Site ownership or contract, zoning and entitlement status, permits, plans, specifications, surveys, and other relevant approvals.',
              ),
              InvestorsPublicCardData(
                icon: Icons.assessment,
                title: 'Budget and schedule',
                description: 'Sources and uses, construction costs, contractor bids, draw assumptions, contingencies, timeline, and cost-to-complete information.',
              ),
              InvestorsPublicCardData(
                icon: Icons.people,
                title: 'Sponsor and execution',
                description: 'Developer and contractor experience, project oversight, equity contribution, liquidity, and the team responsible for delivery.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'A useful first submission',
            title: 'Show where the project stands today—and what remains.',
            description: 'For a new project, share the site and development plan. For a project already underway, include a clear status report and a realistic cost-to-complete picture.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.folder_special,
                title: '01 — Project documents',
                description: 'Address, site details, purchase or ownership documents, plans, specifications, permits, and current project status.',
              ),
              InvestorsPublicCardData(
                icon: Icons.receipt_long_outlined,
                title: '02 — Financial model',
                description: 'Budget, sources and uses, equity invested, existing debt, remaining costs, contingency, and expected project value.',
              ),
              InvestorsPublicCardData(
                icon: Icons.route_outlined,
                title: '03 — Delivery and exit',
                description: 'Construction schedule, key milestones, team responsibilities, leasing or sale assumptions, and repayment or exit strategy.',
              ),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'Construction and development financing is complex and subject to project-specific diligence. This page does not confirm zoning, permit status, loan eligibility, leverage, pricing, or funding availability. Any transaction is subject to verification, underwriting, available capital, and definitive written approval.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'Discuss a development project',
            title: 'Give us the site, the budget, and the current project stage.',
            description: 'A concise project summary helps establish whether a further financing discussion is appropriate.',
            actionLabel: 'Submit a Project',
            route: '/apply',
            secondaryLabel: 'Contact ISL',
            secondaryRoute: '/contact',
          ),
        ],
      ),
    );
  }
}
