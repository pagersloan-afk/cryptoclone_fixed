import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class FixAndFlipPage extends StatelessWidget {
  const FixAndFlipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Real estate investment financing',
      title: 'Capital for acquisition and renovation projects with a defined plan.',
      subtitle: 'Fix-and-flip projects require coordinated decisions around the property basis, renovation scope, budget, schedule, and exit. Investors Solution LLC reviews the full transaction rather than relying on a single headline metric.',
      breadcrumb: 'Financing / Fix & Flip',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'The project',
            title: 'A strong renovation plan starts before the first draw.',
            description: 'The financing discussion should connect the purchase or current basis to the work required, the expected completed value, and a realistic sale or refinance strategy. Every property and sponsor is reviewed on its own facts.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.home_work_outlined,
                title: 'Acquisition or refinance',
                description: 'Describe the property, purchase price or current basis, existing debt, requested capital, and how the financing supports the project.',
              ),
              InvestorsPublicCardData(
                icon: Icons.construction_rounded,
                title: 'Scope and budget',
                description: 'Provide a clear renovation scope, line-item budget, contractor information, contingency assumptions, and expected project schedule.',
              ),
              InvestorsPublicCardData(
                icon: Icons.trending_up_rounded,
                title: 'Value and exit',
                description: 'Support the after-repair value with relevant market evidence and explain whether the planned exit is a resale, refinance, or another documented strategy.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'What a disciplined review considers',
            title: 'Execution risk is part of the capital decision.',
            description: 'A property can look attractive on paper and still face delays, cost overruns, title issues, or market changes. A credible submission acknowledges those risks and explains how the sponsor plans to manage them.',
            dark: true,
            cards: [
              InvestorsPublicCardData(
                icon: Icons.precision_manufacturing_outlined,
                title: 'Sponsor and team',
                description: 'Relevant renovation experience, contractor capacity, ownership structure, and the people responsible for delivering the work.',
              ),
              InvestorsPublicCardData(
                icon: Icons.receipt_long_outlined,
                title: 'Budget discipline',
                description: 'Detailed costs, bids where available, contingency, permits or approvals where required, and a realistic timeline.',
              ),
              InvestorsPublicCardData(
                icon: Icons.north_east,
                title: 'Exit strategy',
                description: 'Expected resale or refinance path, supporting market assumptions, timing, and the plan if the original exit is delayed.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'How to prepare',
            title: 'Give the review team a usable project package.',
            description: 'The initial package does not need to be elaborate, but it should be specific enough to understand the transaction and identify missing information.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.assignment_outlined,
                title: '01 — Property summary',
                description: 'Address, photos if available, purchase contract or ownership details, current condition, and requested financing.',
              ),
              InvestorsPublicCardData(
                icon: Icons.attach_money,
                title: '02 — Project economics',
                description: 'Renovation budget, contractor estimates, expected completed value, comparable sales, and the proposed exit.',
              ),
              InvestorsPublicCardData(
                icon: Icons.fact_check_outlined,
                title: '03 — Diligence and structure',
                description: 'The team identifies additional title, valuation, borrower, construction, and financial information required for review.',
              ),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'Illustrative project considerations are not approval criteria or a promise of leverage, pricing, funding, or timing. Valuation estimates and projected resale proceeds are not guaranteed. Any financing is subject to diligence, underwriting, verification, available capital, and definitive written approval.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'Have a property under review?',
            title: 'Bring the acquisition, renovation plan, and exit strategy together.',
            description: 'Submit the property details and the project information currently available.',
            actionLabel: 'Submit Your Project',
            route: '/apply',
            secondaryLabel: 'Contact ISL',
            secondaryRoute: '/contact',
          ),
        ],
      ),
    );
  }
}
