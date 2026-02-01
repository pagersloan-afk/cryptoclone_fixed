import 'dart:convert';
import 'package:ecommerce_app/models/chart_point.dart';
import 'package:http/http.dart' as http;

class CoinService {
  // Point this to wherever your Node proxy is hosted
  // If it's on the same domain as the app:
  // static const String proxyBase = "https://igegvault.com/proxy?url=";
  static const String proxyBase = "https://igegvault.com/proxy?url=";

  /// Wrap any external URL with the proxy
  static Uri proxied(String url) {
    return Uri.parse(proxyBase + Uri.encodeComponent(url));
  }

  /// Fetches top 50 coins with valid IDs for the Prices screen
  static Future<List<Map<String, dynamic>>> fetchTopCoins() async {
    const apiUrl =
        'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=50&page=1&sparkline=false';

    final response = await http.get(proxied(apiUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      final filtered = data.where((coin) {
        final id = coin['id'];
        return id != null && id is String && id.trim().isNotEmpty;
      });

      return filtered
          .map(
            (coin) => {
              'id': coin['id'],
              'name': coin['name'],
              'symbol': coin['symbol']?.toString().toUpperCase() ?? '',
              'price': coin['current_price'],
              'change': coin['price_change_percentage_24h'],
              'logo': coin['image'],
            },
          )
          .toList();
    } else {
      throw Exception(
        'Failed to load coin data (status ${response.statusCode})',
      );
    }
  }

  /// Fetches full details for a specific coin by ID
  static Future<Map<String, dynamic>> fetchCoinDetails(String coinId) async {
    final apiUrl = 'https://api.coingecko.com/api/v3/coins/$coinId';

    final response = await http.get(proxied(apiUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return {
        'name': data['name'],
        'symbol': data['symbol'].toUpperCase(),
        'logo': data['image']['large'],
        'description': data['description']['en'],
        'homepage': data['links']['homepage'][0],
        'price': data['market_data']['current_price']['usd'],
        'change': data['market_data']['price_change_percentage_24h'],
        'marketCap': data['market_data']['market_cap']['usd'],
        'volume': data['market_data']['total_volume']['usd'],
        'rank': data['market_cap_rank'],
      };
    } else {
      throw Exception(
        'Failed to load coin details (status ${response.statusCode})',
      );
    }
  }

  /// Fetch OHLCV data for candlestick chart
  static Future<List<ChartPoint>> fetchOHLCV(
    String coinId,
    String interval,
    int limit,
  ) async {
    // You can later wire interval/limit into days if you want
    final apiUrl =
        'https://api.coingecko.com/api/v3/coins/$coinId/ohlc?vs_currency=usd&days=1';

    final response = await http.get(proxied(apiUrl));

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to fetch OHLCV data (status ${response.statusCode})',
      );
    }

    final raw = jsonDecode(response.body) as List<dynamic>;

    return raw.map((e) {
      return ChartPoint(
        time: DateTime.fromMillisecondsSinceEpoch(e[0]),
        open: (e[1] as num).toDouble(),
        high: (e[2] as num).toDouble(),
        low: (e[3] as num).toDouble(),
        close: (e[4] as num).toDouble(),
      );
    }).toList();
  }
}
