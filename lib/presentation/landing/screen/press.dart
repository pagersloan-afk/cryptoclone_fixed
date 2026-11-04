import 'package:ecommerce_app/data/auth/repository/press_release_repository.dart';
import 'package:ecommerce_app/models/press_release_model.dart';
import 'package:ecommerce_app/widgets/light_card.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../shared/templates/investors_interior_template.dart';
import '../../shared/templates/investors_public_sections.dart';

// The repository, filtering, pagination and external article navigation are preserved.
class PressPage extends StatefulWidget {
  const PressPage({super.key});

  @override
  State<PressPage> createState() => _PressPageState();
}

class _PressPageState extends State<PressPage> {
  List<PressItem> pressItems = [];
  bool isLoading = true;
  final repo = PressReleaseRepository();
  int currentPage = 1;
  final int itemsPerPage = 5;
  String selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    loadPressReleases();
  }

  Future<void> loadPressReleases() async {
    pressItems = await repo.fetchPressReleases();
    if (mounted) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = selectedCategory == 'All'
        ? pressItems
        : pressItems.where((p) => p.category == selectedCategory).toList();
    final totalPages = (filteredItems.length / itemsPerPage).ceil();
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = (startIndex + itemsPerPage).clamp(0, filteredItems.length).toInt();
    final safeStart = startIndex.clamp(0, filteredItems.length).toInt();
    final pageItems = filteredItems.sublist(safeStart, endIndex);

    return InvestorsInteriorTemplate(
      showContactNavigation: true,
eyebrow: 'Newsroom • Company updates',
      title: 'Press & media',
      subtitle: 'Company announcements, investor communications and market-related updates published by Investors Solution LLC.',
      breadcrumb: 'Company / Press & media',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const InvestorsPublicSection(
            eyebrow: 'Newsroom',
            title: 'Updates and information from ISL.',
            description: 'Browse published releases and updates. For transaction-specific or investor-specific information, refer to the applicable direct communications and definitive documents.',
          ),
          const SizedBox(height: 18),
          _categoryFilters(),
          const SizedBox(height: 18),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 56),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (pageItems.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE2E6EA)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('No press releases are currently available in this category.'),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: pageItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _animatedPressCard(pageItems[i]),
            ),
          const SizedBox(height: 20),
          _pagination(totalPages),
        ],
      ),
    );
  }

  Widget _categoryFilters() {
    const categories = ['All', 'Company News', 'Investor Updates', 'Market Insights'];
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: categories.map((cat) {
        final isSelected = selectedCategory == cat;
        return ChoiceChip(
          label: Text(cat, style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : const Color(0xFF142638),
          )),
          selected: isSelected,
          selectedColor: const Color(0xFF970F14),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: isSelected ? const Color(0xFF970F14) : const Color(0xFFE2E6EA)),
          ),
          onSelected: (_) => setState(() {
            selectedCategory = cat;
            currentPage = 1;
          }),
        );
      }).toList(),
    );
  }

  Widget _animatedPressCard(PressItem item) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - value)),
          child: child,
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          cardColor: Colors.white,
          textTheme: Theme.of(context).textTheme.apply(
            bodyColor: const Color(0xFF18232D),
            displayColor: const Color(0xFF142638),
          ),
        ),
        child: _pressCard(item),
      ),
    );
  }

  Widget _pressCard(PressItem item) {
    final mobile = MediaQuery.sizeOf(context).width < 620;
    return LightCard(
      child: mobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.thumbnail,
                    width: double.infinity,
                    height: 170,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 170, color: const Color(0xFFF5F6F8),
                      alignment: Alignment.center,
                      child: const Icon(Icons.article_outlined, size: 34, color: Color(0xFF788592)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _pressText(item),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.thumbnail,
                    width: 120, height: 120, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 120, height: 120, color: const Color(0xFFF5F6F8),
                      alignment: Alignment.center,
                      child: const Icon(Icons.article_outlined, size: 34, color: Color(0xFF788592)),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(child: _pressText(item)),
              ],
            ),
    );
  }

  Widget _pressText(PressItem item) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(item.category.toUpperCase(), style: const TextStyle(
        fontSize: 10, fontWeight: FontWeight.w800,
        color: Color(0xFF970F14), letterSpacing: 1.1,
      )),
      const SizedBox(height: 7),
      Text(item.title, style: const TextStyle(
        fontSize: 17, height: 1.3, fontWeight: FontWeight.w800,
        color: Color(0xFF142638),
      )),
      const SizedBox(height: 9),
      Text(item.summary, style: const TextStyle(
        fontSize: 13, height: 1.6, color: Color(0xFF526170),
      )),
      const SizedBox(height: 10),
      TextButton(
        onPressed: () => launchUrl(Uri.parse(item.link)),
        style: TextButton.styleFrom(foregroundColor: const Color(0xFF970F14)),
        child: const Text('Read full press release'),
      ),
    ],
  );

  Widget _pagination(int totalPages) {
    if (totalPages <= 1) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      children: List.generate(totalPages, (i) {
        final page = i + 1;
        final isActive = page == currentPage;
        return GestureDetector(
          onTap: () => setState(() => currentPage = page),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF970F14) : Colors.white,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: const Color(0xFFE2E6EA)),
            ),
            child: Text('$page', style: TextStyle(
              color: isActive ? Colors.white : const Color(0xFF142638),
              fontWeight: FontWeight.w700,
            )),
          ),
        );
      }),
    );
  }
}
