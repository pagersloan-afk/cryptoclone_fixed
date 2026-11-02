import 'package:flutter/material.dart';
import 'package:ecommerce_app/core/configs/theme/investors_brand.dart';

/// Shared premium header for legacy public landing routes.
/// The authenticated and administrative application shells are untouched.
class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 760;
    final currentRoute = ModalRoute.of(context)?.settings.name ?? '';
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: InvestorsBrand.contentMaxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: mobile ? 14 : 32, vertical: 16),
            child: Row(
              children: [
                if (mobile)
                  IconButton(
                    tooltip: 'Open navigation',
                    onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
                    icon: const Icon(Icons.menu_rounded, color: InvestorsBrand.navy),
                  ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/landing'),
                  child: const Icon(Icons.account_balance_rounded, color: InvestorsBrand.burgundy, size: 29),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/landing'),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('INVESTORS SOLUTION LLC', style: TextStyle(
                          color: InvestorsBrand.navy, fontSize: 14,
                          fontWeight: FontWeight.w900, letterSpacing: .55,
                        )),
                        SizedBox(height: 4),
                        Text('PRIVATE CREDIT  •  STRUCTURED FINANCE', style: TextStyle(
                          color: InvestorsBrand.muted, fontSize: 8,
                          fontWeight: FontWeight.w800, letterSpacing: .8,
                        )),
                      ],
                    ),
                  ),
                ),
                if (!mobile) ...[
                  _link(context, 'Financing', '/commercial', currentRoute),
                  _link(context, 'Business', '/business', currentRoute),
                  _link(context, 'Investing', '/investing', currentRoute),
                  _link(context, 'About', '/about', currentRoute),
                  _link(context, 'Press', '/press', currentRoute),
                  const SizedBox(width: 8),
                ],
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/signin'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: InvestorsBrand.burgundy,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(horizontal: mobile ? 12 : 18, vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                  ),
                  child: Text(mobile ? 'Login' : 'Client Login', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _link(BuildContext context, String label, String route, String currentRoute) {
    final active = currentRoute == route;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: TextButton(
        onPressed: () => Navigator.pushNamed(context, route),
        style: TextButton.styleFrom(
          foregroundColor: active ? InvestorsBrand.burgundy : InvestorsBrand.navy,
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
        ),
        child: Text(label, style: TextStyle(fontSize: 12, fontWeight: active ? FontWeight.w800 : FontWeight.w600)),
      ),
    );
  }
}
