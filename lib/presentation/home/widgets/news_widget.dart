import 'package:flutter/material.dart';
import 'package:ecommerce_app/services/rss_news_service.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ecommerce_app/screen/news_detail_screen.dart';
import 'package:ecommerce_app/screen/news_screen.dart';

typedef NewsWidgetState = _NewsWidgetState;

class NewsWidget extends StatefulWidget {
  const NewsWidget({super.key});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  Future<void> refreshNews() => _refreshNews();
  late Future<List<Map<String, String>>> _futureNews;

  @override
  void initState() {
    super.initState();
    _futureNews = RssNewsService().fetchNews();
  }

  Future<void> _refreshNews() async {
    setState(() {
      _futureNews = RssNewsService().fetchNews();
    });
    await _futureNews;
  }

  Widget _shimmerItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade800,
        highlightColor: Colors.grey.shade600,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(width: 48, height: 48, color: Colors.black),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      width: double.infinity,
                      color: Colors.black,
                    ),
                    const SizedBox(height: 6),
                    Container(height: 10, width: 120, color: Colors.black),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _newsTile(Map<String, String> item) {
    final title = item['title'] ?? 'Untitled';
    final source = item['source'] ?? 'Unknown';
    final imageUrl = item['image'] ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
      child: Material(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(width: 48, height: 48, color: Colors.grey),
                  )
                : Container(width: 48, height: 48, color: Colors.grey),
          ),
          title: Text(title, style: const TextStyle(color: Colors.white)),
          subtitle: Text(source, style: const TextStyle(color: Colors.white70)),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => NewsDetailScreen(newsItem: item),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: RefreshIndicator(
        onRefresh: _refreshNews,
        child: FutureBuilder<List<Map<String, String>>>(
          future: _futureNews,
          builder: (context, snapshot) {
            final isLoading =
                snapshot.connectionState == ConnectionState.waiting;

            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 4,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '📰 News',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            fontFamily: 'Inter',
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      FullNewsScreen(newsItems: snapshot.data!),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'See All',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF00FFB0),
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Loading
                  if (isLoading)
                    Column(children: List.generate(5, (_) => _shimmerItem()))
                  // Error
                  else if (snapshot.hasError || !snapshot.hasData)
                    Column(children: List.generate(3, (_) => _shimmerItem()))
                  // Empty
                  else if (snapshot.data!.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(
                        child: Text(
                          'No news found.',
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      ),
                    )
                  // News list
                  else
                    Column(
                      children: snapshot.data!
                          .take(5)
                          .map((item) => _newsTile(item))
                          .toList(),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
