import 'package:flutter/material.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

class HomeLoansPage extends StatelessWidget {
  const HomeLoansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InvestorsInteriorTemplate(
      eyebrow: 'Residential financing',
      title: 'A clearer path through your home-financing decision.',
      subtitle: 'Whether you are purchasing a home or reviewing a refinance, the right financing conversation starts with the property, your goals, and a realistic view of the full transaction. Investors Solution LLC helps applicants understand the information needed for a considered review.',
      breadcrumb: 'Financing / Home Loans',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InvestorsPublicSection(
            eyebrow: 'Home financing',
            title: 'Start with the home and the reason for financing.',
            description: 'A home-financing request is more than a loan amount. Property type, occupancy, purchase price or current value, available funds, existing obligations, and timing all help define the right next step.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.home_work_outlined,
                title: 'Home purchase',
                description: 'Discuss a planned purchase, the property profile, expected use, purchase contract, and the funds available for the transaction.',
              ),
              InvestorsPublicCardData(
                icon: Icons.refresh,
                title: 'Refinance review',
                description: 'Explain your current financing, the property’s estimated value, the purpose of the refinance, and whether you are considering a rate-and-term or cash-out request.',
              ),
              InvestorsPublicCardData(
                icon: Icons.apartment_rounded,
                title: 'Property profile',
                description: 'Property type, location, occupancy, condition, and any rental or mixed-use component can affect program fit and the review required.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'Prepare for a useful review',
            title: 'The details that make a financing request easier to assess.',
            description: 'Providing a complete picture at the beginning helps avoid unnecessary back-and-forth. Requirements vary by program and applicant; the items below are common starting points, not a guarantee of eligibility.',
            dark: true,
            cards: [
              InvestorsPublicCardData(
                icon: Icons.person,
                title: 'Borrower information',
                description: 'A summary of the applicant, income or other repayment resources, existing obligations, available assets, and relevant experience.',
              ),
              InvestorsPublicCardData(
                icon: Icons.description_outlined,
                title: 'Property and transaction',
                description: 'Property address, purchase contract or current ownership details, estimated value, occupancy plan, and the requested use of funds.',
              ),
              InvestorsPublicCardData(
                icon: Icons.account_balance_wallet_outlined,
                title: 'Capital and timing',
                description: 'Available contribution, expected closing timeline, current liens where applicable, and any conditions that could affect execution.',
              ),
            ],
          ),
          InvestorsPublicSection(
            eyebrow: 'How the conversation works',
            title: 'A practical process, with no implied approval.',
            description: 'A preliminary inquiry helps establish whether the request may fit a financing pathway. Any potential terms remain subject to documentation, verification, underwriting, and definitive approval.',
            cards: [
              InvestorsPublicCardData(
                icon: Icons.edit,
                title: '01 — Describe the request',
                description: 'Share the property, purpose, requested amount, expected timing, and a short summary of your circumstances.',
              ),
              InvestorsPublicCardData(
                icon: Icons.fact_check_outlined,
                title: '02 — Provide supporting details',
                description: 'If the request appears suitable for further review, provide the property and borrower information requested by the team.',
              ),
              InvestorsPublicCardData(
                icon: Icons.handshake_outlined,
                title: '03 — Review next steps',
                description: 'Discuss whether the transaction can proceed to a fuller review and what documentation or conditions may apply.',
              ),
            ],
          ),
          InvestorsPublicDisclaimer(
            text: 'This page is general information, not a mortgage commitment, rate quote, or approval. Available products, property eligibility, borrower requirements, pricing, and terms depend on the specific program and full review. All financing is subject to underwriting, verification, and definitive written approval.',
          ),
          InvestorsPublicActionPanel(
            eyebrow: 'Discuss your home-financing needs',
            title: 'Bring the property details. Start with a clear conversation.',
            description: 'Share the basic facts of your purchase or refinance request so the team can identify the appropriate next step.',
            actionLabel: 'Start a Financing Request',
            route: '/apply',
            secondaryLabel: 'Contact ISL',
            secondaryRoute: '/contact',
          ),
        ],
      ),
    );
  }
}
