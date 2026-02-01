import 'dart:convert';
import 'package:ecommerce_app/models/trade_data.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;

class CoinGeckoService {
  Future<List<TradeData>> fetchOHLC(String coinId, int days) async {
    String baseUrl =
        'https://api.coingecko.com/api/v3/coins/$coinId/ohlc?vs_currency=usd&days=$days';

    Uri url;
    if (kIsWeb) {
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
          item[1].toDouble(),
          item[2].toDouble(),
          item[3].toDouble(),
          item[4].toDouble(),
          0.0,
        );
      }).toList();
    } else {
      throw Exception('Failed to load OHLC data');
    }
  }
}
