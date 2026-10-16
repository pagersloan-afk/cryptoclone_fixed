import 'package:flutter/material.dart';

/// Dedicated legal hub for Investors Solution LLC.
///
/// Add this screen to your app's navigation and open it from signup or the
/// legal/terms menu. Each tile opens a readable, scrollable document page.
///
/// IMPORTANT: This is a working content draft, not legal advice. Have qualified
/// counsel review the wording and confirm it matches ISL's actual products,
/// practices, and legal obligations before publishing.
class LegalDocumentsScreen extends StatelessWidget {
  const LegalDocumentsScreen({super.key});

  static const List<_LegalDocument> _documents = [
    _LegalDocument(
      id: 'platform-terms',
      title: 'Platform Terms of Service',
      subtitle: 'Rules for using the ISL website and platform',
      icon: Icons.description_outlined,
      sections: [
        _LegalSection(
          '1. Who we are and scope',
          '''
These Terms of Service (“Terms”) govern access to and use of www.igegvault.com and any associated application, portal, forms, communications, and related services operated by Investors Solution LLC (“ISL,” “we,” “us,” or “our”).

By accessing the platform, creating an account, submitting information, or using a service, you agree to these Terms and any separate agreement that applies to a particular loan, financing transaction, investment product, or service. If you do not agree, do not use the relevant service.''',
        ),
        _LegalSection(
          '2. Eligibility and authority',
          '''
You must have legal capacity to enter into the applicable agreement and provide accurate information. If you act for a company, borrower, sponsor, investor, or other entity, you represent that you are authorized to act for that person or entity. ISL may restrict availability by jurisdiction, customer type, transaction type, or applicable law.''',
        ),
        _LegalSection(
          '3. Platform information is not a commitment to lend',
          '''
The platform provides information about ISL, potential financing programs, application pathways, and related services. Website content and preliminary discussions are informational and do not constitute a binding offer, commitment to lend, promise of funding, or final credit approval.

ISL's program overview describes indicative loan sizes of \$100,000 to \$50,000,000+, rates from 8.49%+, terms up to 25 years, and monthly, quarterly, or structured repayment. These parameters depend on the transaction, collateral, leverage, sponsor, structure, available capital, underwriting, verification, and final approval. They are not guaranteed terms available to every applicant. Only definitive written agreements signed by authorized parties establish binding transaction terms.''',
        ),
        _LegalSection(
          '4. Accounts and security',
          '''
You are responsible for keeping your login credentials confidential, using reasonable security practices, and promptly notifying ISL at info@igegvault.com if you suspect unauthorized access or activity. ISL may suspend access when reasonably necessary to protect users, investigate suspected fraud, comply with law, or secure its systems.''',
        ),
        _LegalSection(
          '5. Accurate information and cooperation',
          '''
You agree to submit complete, current, and accurate information and promptly correct material errors. You must not impersonate another person, misrepresent ownership or authority, submit forged or misleading documents, conceal material liabilities, or use the platform for fraud, unlawful activity, or a purpose prohibited by law.''',
        ),
        _LegalSection(
          '6. Permitted and prohibited use',
          '''
You may use the platform only for lawful purposes and in accordance with these Terms. You must not attempt unauthorized access, interfere with platform operation, introduce malicious code, misuse another user's information, infringe intellectual property, or use the platform to facilitate fraud, money laundering, sanctions evasion, or other prohibited conduct.''',
        ),
        _LegalSection(
          '7. Applications and communications',
          '''
Submitting an application or transaction summary permits ISL to review the information for the stated purpose, contact you about the request, and request additional documents. A preliminary review is not approval. ISL may decline, pause, restructure, or discontinue consideration of a transaction, subject to applicable law and any binding agreement already executed.''',
        ),
        _LegalSection(
          '8. Third-party services and intellectual property',
          '''
The platform may link to third-party websites or services. ISL does not control and is not responsible for third-party content, security, availability, or privacy practices. A link does not imply endorsement.

Unless stated otherwise, platform content, branding, text, graphics, and software are owned by or licensed to ISL. You may not reproduce or commercially exploit them without permission, except as permitted by law.''',
        ),
        _LegalSection(
          '9. Disclaimers and limitation of liability',
          '''
To the extent permitted by law, the platform is provided on an “as available” basis. ISL does not warrant uninterrupted access, error-free operation, or that informational materials are complete or suitable for every transaction.

To the extent permitted by applicable law, ISL will not be liable for indirect, incidental, special, consequential, exemplary, or punitive losses arising from use of the platform. Nothing in these Terms excludes liability or rights that cannot lawfully be excluded.''',
        ),
        _LegalSection(
          '10. Suspension, termination, and changes',
          '''
ISL may suspend or terminate platform access for a breach of these Terms, suspected fraud or security risk, legal or regulatory reasons, or operational reasons, subject to applicable law and any rights under a separate agreement.

ISL may update these Terms by posting a revised version and effective date, subject to applicable notice or consent requirements. Changes to an existing signed transaction agreement are governed by that agreement and applicable law.''',
        ),
        _LegalSection('11. Governing law and contact', '''
The ISL Program Overview identifies New York State law as the general governing law, subject to mandatory law that applies. The appropriate court venue and dispute-resolution procedure should be specified in the final approved terms.

Investors Solution LLC
2972 Nostrand Ave, Brooklyn, NY 11229, USA
Mailing address: PO Box 1612, Southampton, NY 11969, USA
DOS: 4204282
Website: www.igegvault.com
Email: info@igegvault.com'''),
      ],
    ),
    _LegalDocument(
      id: 'borrowing-terms',
      title: 'Borrowing Terms & Conditions',
      subtitle: 'Application, underwriting, collateral, and loan obligations',
      icon: Icons.account_balance_outlined,
      sections: [
        _LegalSection(
          '1. Purpose and application',
          '''
These terms describe the general process and expectations for persons and entities seeking financing from ISL. They apply alongside, and do not replace, a final loan agreement, promissory note, security agreement, mortgage or deed of trust, guaranty, escrow instruction, fee agreement, or other transaction document. If a signed transaction document conflicts with these general terms, the signed transaction document controls to the extent stated in it and permitted by law.''',
        ),
        _LegalSection(
          '2. Potential financing categories',
          '''
Subject to availability and underwriting, ISL may evaluate:

• Commercial real estate: acquisition, bridge, fix-and-flip, buy-and-hold, cash-out refinance, land acquisition, construction and development, renovation, improvement, conversion, hospitality, mixed-use, and small commercial property financing.
• Business and commercial: working capital, debt consolidation, equipment, expansion, inventory, contract-backed, franchise, and retail financing.
• Entertainment and project-based: film and television production, distribution-backed financing, music and media, live events, licensing and sponsorship-backed deals, and project-rights monetization.
• International and special projects: selected infrastructure, energy, agriculture, international trade, and government-linked projects, assessed case by case.

ISL may decline a category, geography, collateral type, or transaction, subject to applicable law and any binding commitment.''',
        ),
        _LegalSection(
          '3. Indicative program parameters',
          '''
The ISL Program Overview gives the following indicative parameters, each subject to transaction-specific underwriting and final written approval:

• Loan amount: generally \$100,000 to \$50,000,000+, depending on the transaction.
• Interest rate: rates from 8.49%+, with the actual rate determined by transaction structure, collateral, leverage, term, and underwriting.
• Term: up to 25 years, depending on the program and final agreement.
• Repayment: monthly, quarterly, or another agreed structure.
• Prepayment: the Program Overview states no prepayment penalty. The final signed loan documents must confirm the applicable treatment.
• Collateral: real estate, corporate or business assets, project rights, contracts, or other approved security.
• Down payment or equity: determined case by case.

These parameters are not promises that any applicant will qualify or that any particular rate, amount, term, or structure will be offered.''',
        ),
        _LegalSection(
          '4. Application and underwriting',
          '''
An applicant may begin by submitting a transaction summary or the ISL application at https://igegvault.com/apply. ISL may request the property or project and location; purchase price or current basis; requested loan amount; existing debt; construction or improvement budget; current and projected value; borrower and sponsor background; financial statements; business plan; sources and uses; and proposed repayment or exit strategy.

ISL may verify identity, ownership, authority, creditworthiness, income, assets, liabilities, collateral, valuation, title, liens, insurance, permits, contracts, project rights, guarantors, and source of funds, as appropriate. Applicants must provide reasonably requested documents and authorizations.''',
        ),
        _LegalSection(
          '5. Collateral, guarantors, and equity',
          '''
A transaction may require collateral, a personal or corporate guaranty, sponsor equity, a down payment, reserves, insurance, a valuation, title review, environmental review, legal opinions, or other conditions.

The Program Overview states that unsecured startup loans are not offered; startups may be considered where supported by a strong guarantor, strong collateral, contract-backed revenue, or a clear business plan and financial projections.

No collateral is accepted and no lien is created until the relevant documents are executed and applicable perfection, recording, or filing requirements are completed. The borrower must disclose existing liens and obtain required consents.''',
        ),
        _LegalSection(
          '6. Approval and closing conditions',
          '''
Any indication of interest, preliminary approval, term sheet, or discussion is conditional unless expressly stated otherwise in a binding written commitment. Funding may depend on satisfactory due diligence, final credit approval, completed documentation, confirmed equity contribution, collateral perfection, insurance, escrow instructions, legal and compliance checks, and satisfaction of all closing conditions.

ISL may withdraw or revise a proposal before a binding commitment is formed, subject to applicable law.''',
        ),
        _LegalSection(
          '7. Borrower representations and use of proceeds',
          '''
The borrower must accurately disclose its legal identity, beneficial ownership, authority, financial position, liabilities, litigation, defaults, collateral ownership, use of proceeds, and material project facts. The borrower must not knowingly omit or misstate a material fact.

Loan proceeds may be used only for the purpose approved in the final loan documents. The borrower must not use proceeds for unlawful activity or a materially different purpose without required written consent. ISL may require evidence of disbursement, invoices, closing statements, or project milestones.''',
        ),
        _LegalSection(
          '8. Repayment, servicing, and default',
          '''
The final documents will identify payment dates, payment methods, the party servicing the loan, notice addresses, and how payment disputes or servicing questions are handled. The signed documents will state the interest calculation, amortization, maturity, late charges, default interest, cure periods, events of default, and remedies that apply.

Borrowers should keep copies of executed documents and payment records and promptly update contact, ownership, and financial information when required.''',
        ),
        _LegalSection(
          '9. No guarantee of funding or outcome',
          '''
Submitting an application does not guarantee approval, a particular closing date, disbursement, refinancing, project success, or any exit value. Borrowers should not incur material costs or make irreversible commitments in reliance on an unsigned proposal. Governing law and dispute provisions for a specific transaction will be stated in the executed transaction documents and remain subject to mandatory law.''',
        ),
      ],
    ),
    _LegalDocument(
      id: 'investment-terms',
      title: 'Investment Terms & Conditions',
      subtitle:
          'Important information for any separately approved investment offering',
      icon: Icons.trending_up_outlined,
      sections: [
        _LegalSection(
          '1. Scope and important limitation',
          '''
The ISL Program Overview describes ISL as a private-credit firm that evaluates and structures collateral-driven lending transactions. It does not itself establish that ISL offers a retail investment account, securities offering, pooled fund, note, profit-sharing arrangement, deposit product, or any particular investment to the public.

This section is a general framework only. It must not be used to solicit or accept investments until ISL and qualified legal counsel identify the exact product, issuer, legal structure, offering pathway, investor eligibility, offering documents, payment and custody arrangements, conflicts, liquidity restrictions, tax treatment, and applicable legal requirements.''',
        ),
        _LegalSection(
          '2. No investment offer through general platform content',
          '''
General descriptions of lending programs, sample transactions, potential collateral, or loan parameters are informational and are not an offer to sell or a solicitation to buy a security or other investment. Any authorized investment offering, if available, will be made only through definitive offering documents delivered to eligible persons in compliance with applicable law.''',
        ),
        _LegalSection(
          '3. Product-specific documents required',
          '''
Before accepting funds from an investor, the applicable documents must describe at minimum: the issuer and legal structure; the amount and nature of the investment; the use of proceeds; any interest, distribution, or profit calculation; payment timing and priority; maturity and redemption rights, if any; transfer restrictions; fees and expenses; collateral and security, if any; default and loss allocation; conflicts of interest; tax reporting; investor eligibility; and material risks.''',
        ),
        _LegalSection(
          '4. No guaranteed returns or liquidity',
          '''
Unless an executed, legally enforceable product document expressly provides otherwise, no statement should be understood as guaranteeing investment principal, returns, distributions, liquidity, or the ability to sell or redeem an investment. Investments related to private credit or project financing can be illiquid and may result in partial or total loss.''',
        ),
        _LegalSection(
          '5. Investor verification and suitability',
          '''
If ISL lawfully offers an investment product, prospective investors may be required to provide identity, beneficial ownership, source-of-funds, tax, residency, financial, and investor-status information. Any suitability, sophistication, accredited-investor, qualified-purchaser, or other eligibility standard must be specified for the actual offering. Account registration alone does not establish eligibility or acceptance into an investment.''',
        ),
        _LegalSection(
          '6. Subscription and handling of funds',
          '''
An investor application or expression of interest does not constitute acceptance. Approved offering documents must specify when a subscription becomes binding, where funds must be sent, whether funds are held in escrow, when funds may be returned, and what conditions must be met before acceptance. Users must not be instructed to send funds to an ordinary platform wallet or account unless that method is expressly authorized in approved product documents.''',
        ),
        _LegalSection(
          '7. Conflicts, reporting, and amendments',
          '''
The definitive documents must disclose material conflicts of interest, related-party transactions, allocation policies, reporting frequency, valuation methodology, audit arrangements if any, and procedures for amendments or waivers. Changes to an investor's rights must comply with the governing documents and applicable law.''',
        ),
        _LegalSection(
          '8. Legal review required before use',
          '''
This section is not a substitute for a private placement memorandum, subscription agreement, note purchase agreement, limited liability company agreement, fund documents, or other product-specific contract. ISL counsel must complete and approve the applicable documents before this section is published as binding investment terms.''',
        ),
      ],
    ),
    _LegalDocument(
      id: 'risk-disclosure',
      title: 'Risk Disclosure',
      subtitle:
          'Risks associated with lending and potential investment transactions',
      icon: Icons.warning_amber_outlined,
      sections: [
        _LegalSection(
          '1. General disclosure',
          '''
This disclosure describes material risks associated with applying for or participating in private-credit lending transactions and, only if separately offered under approved documents, investments related to such transactions. It is not exhaustive and does not replace transaction-specific risk factors.''',
        ),
        _LegalSection(
          '2. Credit and repayment risk',
          '''
A borrower may be unable to repay principal, interest, fees, or other amounts when due. Cash flows, collateral values, business performance, project revenue, and exit strategies may deteriorate. A refinancing, sale, distribution, or other expected repayment source may not occur.''',
        ),
        _LegalSection(
          '3. Collateral and recovery risk',
          '''
Collateral can decline in value, become impaired, be difficult to sell, or be subject to prior liens, title defects, disputes, environmental issues, or other claims. Enforcing security may be expensive, delayed, or unsuccessful. Net proceeds from enforcement may be less than the outstanding debt and costs. A guaranty may not produce recovery if the guarantor lacks sufficient assets or enforceable obligations.''',
        ),
        _LegalSection(
          '4. Construction and project risk',
          '''
Construction, renovation, development, entertainment, and project-based transactions may face cost overruns, delays, permitting problems, contractor disputes, labor or materials shortages, weather events, litigation, licensing issues, production or distribution failures, and revenue shortfalls. Project rights or contracts may not be transferable or monetizable as expected.''',
        ),
        _LegalSection(
          '5. Market, rate, and liquidity risk',
          '''
Interest rates, credit conditions, property values, demand, and market liquidity may change. A borrower may be unable to refinance on acceptable terms. A private investment, if separately offered, may have transfer restrictions or no active resale market and may be held for an extended period.''',
        ),
        _LegalSection(
          '6. Underwriting and approval risk',
          '''
ISL may decline a request or change proposed terms after due diligence. Preliminary discussions or indicative parameters are not a commitment to lend. Applicants may incur authorized third-party costs, including appraisal, legal, title, engineering, environmental, or other diligence expenses, even if a transaction does not close.''',
        ),
        _LegalSection(
          '7. Legal, regulatory, tax, and cross-border risk',
          '''
Lending and investment transactions may be affected by changes in law, licensing requirements, enforcement rules, tax treatment, sanctions, foreign-exchange restrictions, or cross-border recognition of contracts and security. Users should obtain independent legal, tax, and financial advice appropriate to their circumstances.''',
        ),
        _LegalSection(
          '8. Fraud, cybersecurity, and information risk',
          '''
Email compromise, impersonation, phishing, unauthorized access, inaccurate documents, or payment-instruction fraud can cause loss. Independently verify material changes to payment instructions through a known, trusted contact channel. Do not rely solely on an email requesting a change in bank or payment details.''',
        ),
        _LegalSection(
          '9. No individualized advice or guaranteed outcome',
          '''
Platform content is general information, not legal, tax, accounting, or personalized investment advice. Each user should evaluate their own objectives, resources, obligations, and risk tolerance and consult independent advisers as appropriate. No application guarantees approval, funding, investment return, or project success.''',
        ),
        _LegalSection(
          '10. Acknowledgment',
          '''
By proceeding with an application or transaction, you acknowledge that transactions can involve material uncertainty and loss, that final terms are set out in transaction-specific documents, and that you have had the opportunity to seek independent professional advice. This acknowledgment does not waive rights that cannot legally be waived.''',
        ),
      ],
    ),
    _LegalDocument(
      id: 'fees-repayment',
      title: 'Fees, Repayment & Loan Privileges',
      subtitle: 'Loan pricing, payment schedules, prepayment, and servicing',
      icon: Icons.payments_outlined,
      sections: [
        _LegalSection(
          '1. Final pricing controls',
          '''
All pricing and repayment obligations must be stated in a written term sheet and definitive loan documents. The Program Overview indicates rates from 8.49+, but the actual interest rate and whether it is fixed, variable, simple, compounded, or calculated on another basis must be expressly stated in the final documents.

The Program Overview does not provide a complete schedule of origination fees, underwriting fees, broker fees, servicing fees, late charges, default interest, legal costs, escrow charges, or third-party expenses.''',
        ),
        _LegalSection(
          '2. Fees and expenses',
          '''
Before a borrower is bound, each fee should be disclosed with its amount or calculation method, due date, refundability, and recipient. Third-party charges may include valuation, title, legal, environmental, inspection, recording, escrow, insurance, and other transaction costs, where applicable.

No fee should be described as mandatory or charged unless authorized by the applicable written agreement and permitted by law.''',
        ),
        _LegalSection(
          '3. Repayment schedule',
          '''
The Program Overview states that repayment may be monthly, quarterly, or structured. The signed loan documents must specify payment amount or calculation, due dates, amortization, maturity date, any interest-only period, balloon payment if applicable, payment method, application of payments, and treatment of non-business days. Borrowers must make payments in the manner and by the deadlines stated in those documents.''',
        ),
        _LegalSection(
          '4. Prepayment',
          '''
The Program Overview states that there is no prepayment penalty. The final loan documents must confirm this for the specific transaction and disclose any conditions or legally required limitations. Borrowers should request a written payoff statement before making a full or partial early payment.''',
        ),
        _LegalSection(
          '5. Late payments and default',
          '''
The loan documents must state any late charge, default interest, cure period, event of default, acceleration right, collection cost, and enforcement remedy. Such amounts and remedies may be imposed only as permitted by the executed agreement and applicable law. This general policy does not create an unspecified fee or penalty.''',
        ),
        _LegalSection(
          '6. Loan privileges and servicing',
          '''
Any privilege—such as early payoff, payment deferral, extension, renewal, modification, additional advance, collateral release, or restructuring—is subject to the signed loan documents and written approval where required. A request does not itself change payment obligations. Any approved change should be documented in writing by authorized parties.''',
        ),
        _LegalSection(
          '7. Escrow and disbursement',
          '''
The Program Overview describes an escrow-standard funding process. For each transaction, the closing instructions must identify the escrow agent or account, conditions to release, required documents, authorized recipients, disbursement timing, and treatment of funds if closing does not occur. The platform must not imply that funds are held in escrow unless that is true for the particular transaction.''',
        ),
        _LegalSection(
          '8. No guaranteed approval or pricing',
          '''
Indicative pricing, amounts, terms, or privileges may change during underwriting and negotiation. Only the final executed documents establish the borrower's rights and obligations.''',
        ),
      ],
    ),
    _LegalDocument(
      id: 'privacy-policy',
      title: 'Privacy Policy',
      subtitle: 'How personal and application information may be handled',
      icon: Icons.privacy_tip_outlined,
      sections: [
        _LegalSection(
          '1. Scope',
          '''
This Privacy Policy describes categories of information ISL may collect and how it may use, disclose, and protect that information when operating its website, application, and lending-related services. ISL must ensure this policy accurately reflects its actual systems, vendors, retention schedule, and legal obligations.''',
        ),
        _LegalSection(
          '2. Information we may collect',
          '''
Depending on the service, ISL may collect:
• Identity and contact data, such as name, address, email, telephone number, date of birth, and government-issued identification where required.
• Account and authentication data, such as login identifiers, account settings, security logs, and authentication records.
• Application and transaction data, such as requested financing, property or project details, ownership, business information, financial statements, existing debt, assets, liabilities, collateral information, repayment plans, and supporting documents.
• Verification and compliance data, such as beneficial ownership, source of funds, identity checks, sanctions or watchlist screening results where lawfully performed, and fraud-prevention signals.
• Technical and usage data, such as device/browser information, IP address, timestamps, diagnostic logs, and interactions with the website, subject to applicable law and actual tracking configuration.
• Communications and preferences, such as inquiries, support messages, consent records, and notices.''',
        ),
        _LegalSection(
          '3. How we use information',
          '''
Subject to applicable law, ISL may use information to operate and secure accounts; review and underwrite applications; verify identity, authority, ownership, collateral, and source of funds; communicate about applications and transactions; prepare, administer, and service agreements; prevent fraud; meet legal, regulatory, recordkeeping, and reporting obligations; resolve disputes; improve platform performance; and enforce contractual rights.''',
        ),
        _LegalSection(
          '4. Legal grounds and required information',
          '''
Depending on applicable law and activity, ISL may process information to provide a requested service or perform a contract, comply with legal obligations, protect legitimate business and security interests, or on the basis of consent where consent is required. If you do not provide information necessary for identity verification, underwriting, or legal compliance, ISL may be unable to evaluate or provide the requested service.''',
        ),
        _LegalSection(
          '5. How information may be disclosed',
          '''
ISL may disclose relevant information to professional advisers, auditors, service providers, identity-verification and fraud-prevention vendors, technology providers, escrow agents, payment providers, prospective or actual transaction participants, and financing or servicing partners, where appropriate and lawful. Information may also be disclosed to regulators, courts, law enforcement, or other parties when required by law or reasonably necessary to protect rights, safety, and security.

The final published policy should identify actual categories of recipients and applicable safeguards.''',
        ),
        _LegalSection(
          '6. Cookies and similar technologies',
          '''
The website may use essential technologies needed for security and operation and, if enabled, analytics or preference technologies. The final policy should identify the technologies actually deployed, their purposes, providers, retention, and available controls. Browser settings may allow some cookies to be blocked, but doing so may affect site functionality.''',
        ),
        _LegalSection(
          '7. Data security and retention',
          '''
ISL should maintain reasonable administrative, technical, and physical safeguards appropriate to the sensitivity of information it handles. No system or transmission method can be guaranteed completely secure.

ISL retains personal information for as long as reasonably necessary for account administration, underwriting, transaction servicing, dispute resolution, legal compliance, and recordkeeping. Actual retention periods depend on the information type and applicable requirements and should be documented in ISL's internal retention schedule.''',
        ),
        _LegalSection(
          '8. Your rights and choices',
          '''
Depending on your location and applicable law, you may have rights to request access to, correction of, deletion of, or a copy of certain personal information, or to object to or restrict certain processing. These rights may be subject to exceptions, including legal and financial-recordkeeping obligations.

Contact info@igegvault.com to submit a request. ISL should implement a verification and response process and add any jurisdiction-specific rights notices required by law.''',
        ),
        _LegalSection(
          '9. Children and international transfers',
          '''
The platform is intended for business and financial services users and is not directed to children. ISL should not knowingly collect children's personal information where prohibited by law. If personal information is accessed or processed across borders, ISL will use any transfer mechanism and notices required by applicable law. The final policy should reflect actual age eligibility and processing locations.''',
        ),
        _LegalSection('10. Changes and contact', '''
ISL may update this policy by posting a revised version with a new effective date and providing notice where required.

Investors Solution LLC
Email: info@igegvault.com
Mail: PO Box 1612, Southampton, NY 11969, USA'''),
      ],
    ),
    _LegalDocument(
      id: 'aml-kyc',
      title: 'AML/KYC Requirements',
      subtitle: 'Identity checks, source of funds, and compliance review',
      icon: Icons.verified_user_outlined,
      sections: [
        _LegalSection(
          '1. Purpose',
          '''
ISL seeks to prevent its services from being used for fraud, money laundering, terrorist financing, sanctions evasion, corruption, identity theft, or other unlawful activity. The controls applicable to a particular transaction depend on the service, parties, jurisdictions, financial institutions involved, and laws that apply. This policy is not a representation that a specific regulatory program applies unless confirmed by counsel.''',
        ),
        _LegalSection(
          '2. Identity and entity verification',
          '''
Applicants, borrowers, guarantors, beneficial owners, authorized representatives, and—if a lawful investment product is offered—prospective investors may be asked to provide documents and information needed to verify identity and authority. For entities, this may include formation documents, registration details, ownership charts, beneficial-owner information, resolutions, and proof of signing authority.''',
        ),
        _LegalSection(
          '3. Source of funds and transaction purpose',
          '''
ISL may request information reasonably needed to understand the origin of funds, the purpose of a transaction, the source of equity contributions, the origin of collateral, expected payment flows, and the parties who will receive proceeds. Supporting material may include bank statements, financial statements, contracts, invoices, tax or business records, sale documents, and explanations of unusual activity, subject to applicable law.''',
        ),
        _LegalSection(
          '4. Screening and risk-based review',
          '''
Where lawful and appropriate, ISL or its service providers may conduct sanctions, politically exposed person, adverse-media, fraud, or other risk-based screening. Additional review may be required for complex ownership, high-risk jurisdictions, unusual transaction structures, unexplained third-party payments, or inconsistencies in documents.''',
        ),
        _LegalSection(
          '5. Cooperation and accurate information',
          '''
You must provide accurate, complete, and current information and promptly respond to reasonable verification requests. You must not use false identities, conceal beneficial ownership, submit altered documents, route funds to obscure their origin, or request that ISL disregard applicable legal requirements.''',
        ),
        _LegalSection(
          '6. Restrictions, delays, and refusal',
          '''
ISL may delay, decline, suspend, or terminate an application or transaction where information is incomplete, verification cannot be completed, fraud is suspected, a sanctions or legal concern arises, or proceeding would create unacceptable legal or risk exposure, subject to applicable law and any binding agreement. ISL may be prohibited from explaining certain actions or disclosures.''',
        ),
        _LegalSection(
          '7. Payments and third parties',
          '''
Payments must be made through the channels and to the accounts specified in approved written instructions. ISL may refuse unexplained payments from unrelated third parties, payments inconsistent with transaction documents, or payment methods that cannot be adequately verified.

Do not send funds or sensitive documents to an individual or account merely because a message appears to come from ISL. Verify instructions through a known, trusted contact channel.''',
        ),
        _LegalSection(
          '8. Recordkeeping and reporting',
          '''
ISL may retain verification and transaction records for periods required by law or reasonably necessary for legitimate business purposes. Where a law requires a report or prohibits disclosure of a report, ISL may make the required disclosure and may not be able to notify the affected person. Counsel must identify the specific recordkeeping and reporting obligations applicable to ISL and each product.''',
        ),
        _LegalSection(
          '9. No circumvention and contact',
          '''
Users must not use the platform to evade sanctions, disguise the origin or destination of funds, conceal a prohibited party, or structure transactions to avoid applicable legal requirements.

Compliance questions: info@igegvault.com. Do not email highly sensitive identity or financial documents unless ISL has provided an approved secure submission method.''',
        ),
      ],
    ),
  ];

  static void openDocument(BuildContext context, String title) {
    final document = _documents.firstWhere((item) => item.title == title);

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LegalDocumentDetailScreen(document: document),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC40000),
          brightness: Brightness.light,
          surface: const Color(0xFFF5F1F1),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF222222),
          elevation: 0,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Legal & Agreements')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Text(
                'Borrower & Investor Legal Center',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Read the terms and policies that may apply to your use of Investors Solution LLC services. Tap any section to open the full document.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF666666),
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 20),
              ..._documents.map(
                (document) => Card(
                  color: const Color(0xFFF5F1F1),
                  elevation: 3,
                  shadowColor: const Color(0x1F000000),
                  margin: const EdgeInsets.only(bottom: 10),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: theme.colorScheme.primaryContainer,
                      foregroundColor: theme.colorScheme.onPrimaryContainer,
                      child: Icon(document.icon),
                    ),
                    title: Text(
                      document.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF222222),
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(document.subtitle),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              LegalDocumentDetailScreen(document: document),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Company details',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'INVESTORS SOLUTION LLC\\n'
                '2972 Nostrand Ave, Brooklyn, NY 11229, USA\\n'
                'PO Box 1612, Southampton, NY 11969\\n'
                'DOS: 4204282\\n'
                'www.igegvault.com\\n'
                'info@igegvault.com',
              ),
              const SizedBox(height: 12),
              Text(
                'Draft notice: These documents must be reviewed by qualified legal counsel and checked against ISL’s actual business practices before publication. The investment section is not an offer to invest.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: const Color(0xFFC40000),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LegalDocumentDetailScreen extends StatelessWidget {
  const LegalDocumentDetailScreen({super.key, required this.document});

  final _LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC40000),
          brightness: Brightness.light,
          surface: const Color(0xFFF5F1F1),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF222222),
          elevation: 0,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            document.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        body: SafeArea(
          child: SelectionArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              children: [
                Text(
                  document.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Investors Solution LLC · www.igegvault.com',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF666666),
                  ),
                ),
                const SizedBox(height: 20),
                ...document.sections.map(
                  (section) => Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          section.heading,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          section.body,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 32),
                Text(
                  'Questions? Contact info@igegvault.com',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'The information on this page is for general informational purposes. Your rights and obligations are governed by the applicable agreements and relevant law.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF666666),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LegalDocument {
  const _LegalDocument({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.sections,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<_LegalSection> sections;
}

class _LegalSection {
  const _LegalSection(this.heading, this.body);

  final String heading;
  final String body;
}
