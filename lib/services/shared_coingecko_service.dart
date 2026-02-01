import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;

/// Shared CoinGecko cache/service to prevent rate limiting and share data across widgets.
class SharedCoinGeckoService {
  static final SharedCoinGeckoService _instance =
      SharedCoinGeckoService._internal();
  factory SharedCoinGeckoService() => _instance;
  SharedCoinGeckoService._internal();

  // Cache for market data (top coins)
  List<Map<String, dynamic>>? _marketCache;
  DateTime? _marketCacheTime;

  // Cache for watchlist data
  List<Map<String, dynamic>>? _watchlistCache;
  DateTime? _watchlistCacheTime;

  // Cache for 24h change per coin
  final Map<String, double> _changeCache = {};
  final Map<String, DateTime> _changeCacheTime = {};

  // Cache duration
  static const Duration cacheDuration = Duration(seconds: 60);

  Future<List<Map<String, dynamic>>> getTopCoins() async {
    if (_marketCache != null &&
        _marketCacheTime != null &&
        DateTime.now().difference(_marketCacheTime!) < cacheDuration) {
      return _marketCache!;
    }
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=10&page=1&sparkline=false',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      _marketCache = data
          .map<Map<String, dynamic>>(
            (coin) => {
              'name': coin['name'] ?? '',
              'symbol': coin['symbol']?.toUpperCase() ?? '',
              'price': coin['current_price'] ?? 0.0,
              'change': coin['price_change_percentage_24h'] ?? 0.0,
              'image': coin['image'] ?? '',
            },
          )
          .toList();
      _marketCacheTime = DateTime.now();
      return _marketCache!;
    } else {
      throw Exception('Failed to load market data: ${response.statusCode}');
    }
  }

  Future<List<Map<String, dynamic>>> getWatchlistCoins(List<String> ids) async {
    if (_watchlistCache != null &&
        _watchlistCacheTime != null &&
        DateTime.now().difference(_watchlistCacheTime!) < cacheDuration) {
      return _watchlistCache!;
    }
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&ids=${ids.join(',')}&order=market_cap_desc&per_page=${ids.length}&page=1&sparkline=false',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      _watchlistCache = data
          .map<Map<String, dynamic>>(
            (coin) => {
              'name': coin['name'] ?? 'Unknown',
              'symbol': (coin['symbol'] ?? '').toString().toUpperCase(),
              'price': coin['current_price']?.toDouble() ?? 0.0,
              'change': coin['price_change_percentage_24h']?.toDouble() ?? 0.0,
              'image': coin['image'] ?? '',
            },
          )
          .toList();
      _watchlistCacheTime = DateTime.now();
      return _watchlistCache!;
    } else {
      throw Exception('Failed to load watchlist data: ${response.statusCode}');
    }
  }

  Future<double> get24hChange(String coinId) async {
    if (_changeCache.containsKey(coinId) &&
        _changeCacheTime[coinId] != null &&
        DateTime.now().difference(_changeCacheTime[coinId]!) < cacheDuration) {
      return _changeCache[coinId]!;
    }
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&ids=$coinId',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      double change = 0.0;
      if (data.isNotEmpty && data[0]['price_change_percentage_24h'] != null) {
        change = (data[0]['price_change_percentage_24h'] as num).toDouble();
      }
      _changeCache[coinId] = change;
      _changeCacheTime[coinId] = DateTime.now();
      return change;
    } else {
      throw Exception('Failed to load 24h change: ${response.statusCode}');
    }
  }
}
