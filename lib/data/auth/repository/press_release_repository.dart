import 'package:ecommerce_app/models/press_release_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PressReleaseRepository {
  final supabase = Supabase.instance.client;

  Future<List<PressItem>> fetchPressReleases() async {
    final response = await supabase
        .from('press_items')
        .select()
        .order('created_at', ascending: false);

    return response.map<PressItem>((item) {
      return PressItem(
        title: item['title'],
        summary: item['summary'],
        link: item['link'],
        category: item['category'],
        thumbnail: item['thumbnail_url'], // full Supabase URL
        date: DateTime.parse(item['created_at']),
      );
    }).toList();
  }
}
