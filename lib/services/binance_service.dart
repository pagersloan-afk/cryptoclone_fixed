import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:ecommerce_app/models/trade_data.dart';

/// Maps common coin names to Binance trading symbols
String getBinanceSymbol(String coin) {
  switch (coin.toLowerCase()) {
    case 'bitcoin':
      return 'BTCUSDT';
    case 'ethereum':
      return 'ETHUSDT';
    case 'binancecoin':
      return 'BNBUSDT';
    default:
      return 'BTCUSDT';
  }
}

class BinanceService {
  Future<List<TradeData>> fetchOHLCV(
    String coinName,
    String interval,
    int limit,
  ) async {
    final symbol = getBinanceSymbol(coinName);
    String baseUrl =
        'https://api.binance.com/api/v3/klines?symbol=$symbol&interval=$interval&limit=$limit';
    Uri url;
    if (kIsWeb) {
      // Use a public CORS proxy for web only
      url = Uri.parse(
        'https://igegvault.com/proxy?url=${Uri.encodeComponent(baseUrl)}',
      );
    } else {
      url = Uri.parse(baseUrl);
    }

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> rawData = jsonDecode(response.body);
      return rawData.map((item) {
        return TradeData(
          DateTime.fromMillisecondsSinceEpoch(item[0]),
          double.parse(item[1]),
          double.parse(item[2]),
          double.parse(item[3]),
          double.parse(item[4]),
          double.parse(item[5]),
        );
      }).toList();
    } else {
      throw Exception('Failed to load OHLCV data from Binance');
    }
  }

  Future<double?> fetchDynamicChange(String coinName) async {
    final symbol = getBinanceSymbol(coinName);
    String baseUrl =
        'https://api.binance.com/api/v3/ticker/24hr?symbol=$symbol';
    Uri url;
    if (kIsWeb) {
      url = Uri.parse(
        'https://igegvault.com/proxy?url=${Uri.encodeComponent(baseUrl)}',
      );
    } else {
      url = Uri.parse(baseUrl);
    }

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return double.tryParse(data['priceChangePercent'] ?? '0');
      } else {
        print('Failed to fetch dynamic change: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching dynamic change: $e');
      return null;
    }
  }
}
