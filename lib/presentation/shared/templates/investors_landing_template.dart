import 'package:flutter/material.dart';
import '../../../core/configs/theme/investors_brand.dart';
import 'investors_footer_template.dart';
import '../../landing/sections/index/landing_mobile_drawer.dart';

/// Premium public-facing landing page composition.
/// Supply the actual page sections as [sections]; this template owns the
/// shared navigation, hero treatment, responsive width and footer.
class InvestorsLandingTemplate extends StatelessWidget {
  final String eyebrow;
  final String headline;
  final String description;
  final List<Widget> sections;
  final String primaryActionLabel;
  final String primaryActionRoute;
  final String secondaryActionLabel;
  final String secondaryActionRoute;
  final Widget? heroVisual;

  const InvestorsLandingTemplate({
    super.key,
    required this.eyebrow,
    required this.headline,
    required this.description,
    required this.sections,
    this.primaryActionLabel = 'Explore Financing',
    this.primaryActionRoute = '/commercial',
    this.secondaryActionLabel = 'Investor Access',
    this.secondaryActionRoute = '/signin',
    this.heroVisual,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const LandingMobileDrawer(),
      body: SelectionArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _LandingHeader(),
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [InvestorsBrand.navy, InvestorsBrand.deepBurgundy],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -70, top: -90,
                      child: Container(
                        width: 320, height: 320,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.08),
                            width: 38,
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: mobile ? 22 : 42,
                            vertical: mobile ? 58 : 92,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 6,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      eyebrow.toUpperCase(),
                                      style: const TextStyle(
                                        color: Color(0xFFE3B4B5),
                                        fontSize: 11, letterSpacing: 2.2,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      headline,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: mobile ? 38 : 58,
                                        height: 1.08,
                                        letterSpacing: -1.2,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    ConstrainedBox(
                                      constraints: const BoxConstraints(maxWidth: 620),
                                      child: Text(
                                        description,
                                        style: const TextStyle(
                                          color: Color(0xFFD8E0E6),
                                          fontSize: 16, height: 1.75,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 30),
                                    Wrap(
                                      spacing: 12, runSpacing: 12,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () => Navigator.pushNamed(context, primaryActionRoute),
                                          child: Text(primaryActionLabel),
                                        ),
                                        OutlinedButton(
                                          onPressed: () => Navigator.pushNamed(context, secondaryActionRoute),
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: Colors.white,
                                            side: const BorderSide(color: Color(0xFF8798A5)),
                                          ),
                                          child: Text(secondaryActionLabel),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (!mobile && heroVisual != null) ...[
                                const SizedBox(width: 42),
                                Expanded(flex: 5, child: heroVisual!),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ...sections,
              const InvestorsFooterTemplate(),
            ],
          ),
        ),
      ),
    );
  }
}

class _LandingHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    return Container(
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: mobile ? 18 : 36, vertical: 17),
            child: Row(
              children: [
                const Icon(Icons.account_balance, color: InvestorsBrand.burgundy, size: 29),
                const SizedBox(width: 11),
                const Expanded(
                  child: Text(
                    'INVESTORS SOLUTION LLC',
                    style: TextStyle(
                      color: InvestorsBrand.navy, fontSize: 15,
                      fontWeight: FontWeight.w900, letterSpacing: 0.7,
                    ),
                  ),
                ),
                if (!mobile) ...[
                  _link(context, 'Financing', '/commercial'),
                  _link(context, 'Business', '/business'),
                  _link(context, 'Investing', '/investing'),
                  _link(context, 'About', '/about'),
                  _link(context, 'Press', '/press'),
                  _link(context, 'Contact', '/contact'),
                  const SizedBox(width: 8),
                ] else
                  Builder(
                    builder: (context) => IconButton(
                      tooltip: 'Open navigation',
                      onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
                      icon: const Icon(Icons.menu_rounded, color: InvestorsBrand.navy),
                    ),
                  ),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/signin'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: InvestorsBrand.burgundy,
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  child: Text(mobile ? 'Login' : 'Client Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _link(BuildContext context, String label, String route) => TextButton(
    onPressed: () => Navigator.pushNamed(context, route),
    style: TextButton.styleFrom(foregroundColor: InvestorsBrand.navy),
    child: Text(label),
  );
}
