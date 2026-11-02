import 'package:flutter/material.dart';
import '../../../core/configs/theme/investors_brand.dart';

class InvestorsFooterTemplate extends StatelessWidget {
  final String phone;
  final String email;
  final String website;
  final List<InvestorsFooterLink> links;
  final String? disclosure;

  const InvestorsFooterTemplate({
    super.key,
    this.phone = '+1 (917) 336-2521',
    this.email = 'info@igegvault.com',
    this.website = 'igegvault.com',
    this.links = const [
      InvestorsFooterLink('About Investors Solution', '/about'),
      InvestorsFooterLink('Financing Programs', '/commercial'),
      InvestorsFooterLink('Investment Overview', '/investing'),
      InvestorsFooterLink('Press & Media', '/press'),
      InvestorsFooterLink('Contact', '/contact'),
      InvestorsFooterLink('Privacy & Terms', '/legal'),
    ],
    this.disclosure,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;

    return Container(
      width: double.infinity,
      color: InvestorsBrand.navy,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: InvestorsBrand.contentMaxWidth,
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              mobile ? 22 : 36, 46, mobile ? 22 : 36, 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                if (mobile)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _companyBlock(),
                      const SizedBox(height: 28),
                      _contactBlock(),
                      const SizedBox(height: 24),
                      _linksBlock(context),
                    ],
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _companyBlock()),
                      const SizedBox(width: 56),
                      Expanded(child: _contactBlock()),
                      Expanded(child: _linksBlock(context)),
                    ],
                  ),
                const SizedBox(height: 34),
                Container(height: 1, color: const Color(0xFF3B5061)),
                const SizedBox(height: 18),
                Text(
                  disclosure ??
                      'All financing, investment and other services are subject to eligibility, due diligence, applicable law and definitive written agreements. Loan terms, rates, amounts and structures are indicative only and remain subject to due diligence, verification, underwriting, applicable law and final written approval. Nothing on this website is a commitment to lend, an offer to sell securities, or investment, legal, tax or financial advice. Investment opportunities involve risk, including possible loss of principal; any offering terms, eligibility, fees, liquidity and risk factors are governed only by the applicable definitive offering documents.',
                  style: const TextStyle(
                    color: Color(0xFFB9C5CF), fontSize: 11, height: 1.6,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '© ${DateTime.now().year} Investors Solution LLC. All rights reserved.',
                  style: const TextStyle(
                    color: Color(0xFF9EADB9), fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _companyBlock() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      Text(
        'INVESTORS SOLUTION LLC',
        style: TextStyle(
          color: Colors.white, fontSize: 18,
          fontWeight: FontWeight.w800, letterSpacing: 1.1,
        ),
      ),
      SizedBox(height: 10),
      Text(
        'PRIVATE CREDIT  •  STRUCTURED FINANCE  •  ENTERTAINMENT CAPITAL',
        style: TextStyle(
          color: Color(0xFFD9E0E6), fontSize: 10,
          fontWeight: FontWeight.w700, letterSpacing: 1.1,
        ),
      ),
      SizedBox(height: 18),
      Text(
        'New York-based private credit and structured finance for real estate, commercial ventures, entertainment projects and selected special situations.',
        style: TextStyle(color: Color(0xFFCBD4DC), height: 1.6, fontSize: 13),
      ),
    ],
  );

  Widget _contactBlock() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('CONNECT', style: _footerHeading),
      const SizedBox(height: 14),
      _contactLine(Icons.phone_outlined, phone),
      _contactLine(Icons.mail_outline, email),
      _contactLine(Icons.language, website),
      _contactLine(Icons.location_on_outlined, 'Southampton, NY  •  Brooklyn, NY'),
    ],
  );

  Widget _linksBlock(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('COMPANY', style: _footerHeading),
      const SizedBox(height: 10),
      ...links.map((link) => _link(context, link)),
    ],
  );

  Widget _contactLine(IconData icon, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFFE1A7A9)),
        const SizedBox(width: 9),
        Flexible(
          child: Text(value, style: const TextStyle(
            color: Color(0xFFD9E0E6), fontSize: 12,
          )),
        ),
      ],
    ),
  );

  Widget _link(BuildContext context, InvestorsFooterLink link) => TextButton(
    onPressed: () => Navigator.pushNamed(context, link.route),
    style: TextButton.styleFrom(
      foregroundColor: const Color(0xFFD9E0E6),
      padding: const EdgeInsets.symmetric(vertical: 5),
      alignment: Alignment.centerLeft,
    ),
    child: Text(link.label),
  );

  static const _footerHeading = TextStyle(
    color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800,
    letterSpacing: 1.4,
  );
}

class InvestorsFooterLink {
  final String label;
  final String route;
  const InvestorsFooterLink(this.label, this.route);
}
