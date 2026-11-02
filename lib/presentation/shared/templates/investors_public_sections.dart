import 'package:flutter/material.dart';
import '../../../core/configs/theme/investors_brand.dart';

/// Reusable, responsive content blocks for the public Investors Solution site.
/// These widgets are presentation-only and do not perform business operations.
class InvestorsPublicSection extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String description;
  final List<InvestorsPublicCardData> cards;
  final bool dark;
  final Widget? trailing;

  const InvestorsPublicSection({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.description,
    this.cards = const [],
    this.dark = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    final foreground = dark ? Colors.white : InvestorsBrand.navy;
    final body = dark ? const Color(0xFFD6DEE5) : InvestorsBrand.body;
    return Container(
      width: double.infinity,
      color: dark ? InvestorsBrand.navy : Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 20 : 36,
        vertical: mobile ? 42 : 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(eyebrow.toUpperCase(), style: TextStyle(
                color: dark ? const Color(0xFFE0B4B6) : InvestorsBrand.burgundy,
                fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.8,
              )),
              const SizedBox(height: 12),
              Text(title, style: TextStyle(
                color: foreground, fontSize: mobile ? 27 : 34,
                height: 1.16, fontWeight: FontWeight.w800, letterSpacing: -0.5,
              )),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Text(description, style: TextStyle(
                  color: body, fontSize: 15, height: 1.7,
                )),
              ),
              if (cards.isNotEmpty) ...[
                const SizedBox(height: 30),
                LayoutBuilder(builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 980 ? 3 : (constraints.maxWidth >= 620 ? 2 : 1);
                  final spacing = 16.0;
                  final width = (constraints.maxWidth - spacing * (columns - 1)) / columns;
                  return Wrap(
                    spacing: spacing, runSpacing: spacing,
                    children: cards.map((card) => SizedBox(
                      width: width,
                      child: InvestorsPublicCard(data: card, dark: dark),
                    )).toList(),
                  );
                }),
              ],
              if (trailing != null) ...[
                const SizedBox(height: 24),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class InvestorsPublicCardData {
  final IconData icon;
  final String title;
  final String description;
  final String? detail;
  const InvestorsPublicCardData({
    required this.icon, required this.title, required this.description, this.detail,
  });
}

class InvestorsPublicCard extends StatelessWidget {
  final InvestorsPublicCardData data;
  final bool dark;
  const InvestorsPublicCard({super.key, required this.data, this.dark = false});

  @override
  Widget build(BuildContext context) {
    final bg = dark ? const Color(0xFF20384B) : Colors.white;
    final border = dark ? const Color(0xFF3B5061) : InvestorsBrand.border;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: bg, borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
        boxShadow: dark ? null : const [
          BoxShadow(color: Color(0x080E2433), blurRadius: 22, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: dark ? const Color(0xFF344C60) : InvestorsBrand.paleRed,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(data.icon, color: dark ? const Color(0xFFE2B9BA) : InvestorsBrand.burgundy, size: 21),
          ),
          const SizedBox(height: 18),
          Text(data.title, style: TextStyle(
            color: dark ? Colors.white : InvestorsBrand.navy,
            fontSize: 17, fontWeight: FontWeight.w800, height: 1.25,
          )),
          const SizedBox(height: 9),
          Text(data.description, style: TextStyle(
            color: dark ? const Color(0xFFD1DBE3) : InvestorsBrand.body,
            fontSize: 13, height: 1.65,
          )),
          if (data.detail != null) ...[
            const SizedBox(height: 12),
            Text(data.detail!, style: TextStyle(
              color: dark ? const Color(0xFFE2B9BA) : InvestorsBrand.burgundy,
              fontSize: 11, fontWeight: FontWeight.w800,
            )),
          ],
        ],
      ),
    );
  }
}

class InvestorsPublicMetrics extends StatelessWidget {
  const InvestorsPublicMetrics({super.key});
  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 700;
    final items = const [
      ('LOAN SIZE', r'$100K–$50M+'),
      ('INDICATIVE RATES', 'From 8.49%+'),
      ('TERM LENGTH', 'Up to 25 years'),
      ('PREPAYMENT', 'No penalty'),
    ];
    return Container(
      color: InvestorsBrand.paleNavy,
      padding: EdgeInsets.symmetric(horizontal: mobile ? 18 : 36, vertical: 26),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 22,
            children: items.map((item) => SizedBox(
              width: mobile ? 145 : 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.$1, style: const TextStyle(
                    color: InvestorsBrand.muted, fontSize: 9,
                    fontWeight: FontWeight.w800, letterSpacing: 1.2,
                  )),
                  const SizedBox(height: 7),
                  Text(item.$2, style: const TextStyle(
                    color: InvestorsBrand.navy, fontSize: 19,
                    fontWeight: FontWeight.w800,
                  )),
                ],
              ),
            )).toList(),
          ),
        ),
      ),
    );
  }
}

class InvestorsPublicActionPanel extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String description;
  final String actionLabel;
  final String route;
  final String? secondaryLabel;
  final String? secondaryRoute;

  const InvestorsPublicActionPanel({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.route,
    this.secondaryLabel,
    this.secondaryRoute,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow.toUpperCase(), style: const TextStyle(
          color: Color(0xFFE4BFC0), fontSize: 10,
          fontWeight: FontWeight.w800, letterSpacing: 1.7,
        )),
        const SizedBox(height: 10),
        Text(title, style: TextStyle(
          color: Colors.white, fontSize: mobile ? 25 : 30,
          fontWeight: FontWeight.w800, height: 1.15,
        )),
        const SizedBox(height: 10),
        Text(description, style: const TextStyle(
          color: Color(0xFFE0D6D7), fontSize: 14, height: 1.65,
        )),
      ],
    );
    final actions = Wrap(spacing: 10, runSpacing: 10, children: [
      ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, route),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white, foregroundColor: InvestorsBrand.deepBurgundy,
        ),
        child: Text(actionLabel),
      ),
      if (secondaryLabel != null && secondaryRoute != null)
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, secondaryRoute!),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFFB98E90)),
          ),
          child: Text(secondaryLabel!),
        ),
    ]);
    return Container(
      width: double.infinity,
      color: InvestorsBrand.deepBurgundy,
      padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 36, vertical: 44),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: mobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [copy, const SizedBox(height: 22), actions],
                )
              : Row(
                  children: [
                    Expanded(child: copy),
                    const SizedBox(width: 28),
                    actions,
                  ],
                ),
        ),
      ),
    );
  }
}

class InvestorsPublicDisclaimer extends StatelessWidget {
  final String text;
  const InvestorsPublicDisclaimer({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: InvestorsBrand.paleNavy,
    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, color: InvestorsBrand.burgundy, size: 18),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(
              color: InvestorsBrand.body, fontSize: 11, height: 1.6,
            ))),
          ],
        ),
      ),
    ),
  );
}
