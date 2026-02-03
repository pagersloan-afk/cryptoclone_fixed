import 'package:ecommerce_app/data/auth/repository/press_release_repository.dart';
import 'package:ecommerce_app/models/press_release_model.dart';
import 'package:ecommerce_app/widgets/light_card.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// ---------------------- PRESS PAGE ----------------------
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
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = selectedCategory == 'All'
        ? pressItems
        : pressItems.where((p) => p.category == selectedCategory).toList();

    final totalPages = (filteredItems.length / itemsPerPage).ceil();
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = (startIndex + itemsPerPage).clamp(0, filteredItems.length);

    final pageItems = filteredItems.sublist(startIndex, endIndex);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1100),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔙 BACK BUTTON (added)
              IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  size: 28,
                  color: Colors.black,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),

              // Adjust spacing between back button and title
              const SizedBox(height: 10),

              Text(
                'Press & Media',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(color: Colors.black),
              ),

              const SizedBox(height: 20),

              _categoryFilters(),

              const SizedBox(height: 20),

              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        itemCount: pageItems.length,
                        itemBuilder: (_, i) => _animatedPressCard(pageItems[i]),
                      ),
              ),

              const SizedBox(height: 20),

              _pagination(totalPages),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------- CATEGORY FILTERS ----------------------
  Widget _categoryFilters() {
    final categories = [
      'All',
      'Company News',
      'Investor Updates',
      'Market Insights',
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: categories.map((cat) {
        final isSelected = selectedCategory == cat;

        return ChoiceChip(
          label: Text(
            cat,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
          selected: isSelected,
          selectedColor: const Color(0xFFB31B1B),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(
              color: isSelected ? const Color(0xFFB31B1B) : Colors.black26,
            ),
          ),
          onSelected: (_) {
            setState(() {
              selectedCategory = cat;
              currentPage = 1;
            });
          },
        );
      }).toList(),
    );
  }

  // ---------------------- ANIMATED CARD ----------------------
  Widget _animatedPressCard(PressItem item) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Theme(
        data: Theme.of(context).copyWith(
          cardColor: Colors.white,
          textTheme: Theme.of(context).textTheme.apply(
            bodyColor: Colors.black,
            displayColor: Colors.black,
          ),
        ),
        child: _pressCard(item),
      ),
    );
  }

  // ---------------------- PRESS CARD ----------------------
  Widget _pressCard(PressItem item) {
    return LightCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item.thumbnail,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Image.asset(
                'assets/images/press_default.png',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.category.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB31B1B),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item.summary,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed: () => launchUrl(Uri.parse(item.link)),
                  child: const Text(
                    'Read Full Press Release',
                    style: TextStyle(color: Color(0xFFB31B1B)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------- PAGINATION ----------------------
  Widget _pagination(int totalPages) {
    if (totalPages <= 1) return const SizedBox.shrink();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (i) {
        final page = i + 1;
        final isActive = page == currentPage;

        return GestureDetector(
          onTap: () => setState(() => currentPage = page),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFB31B1B) : Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.black12),
            ),
            child: Text(
              '$page',
              style: TextStyle(
                color: isActive ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }),
    );
  }
}
