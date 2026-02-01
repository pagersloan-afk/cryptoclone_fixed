class PressItem {
  final String title;
  final String summary;
  final String link;
  final String category; // Company News, Investor Updates, Market Insights
  final String thumbnail; // local asset or network image
  final DateTime date;

  PressItem({
    required this.title,
    required this.summary,
    required this.link,
    required this.category,
    required this.thumbnail,
    required this.date,
  });
}
