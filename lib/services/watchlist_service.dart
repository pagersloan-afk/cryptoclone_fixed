import 'package:ecommerce_app/services/shared_coingecko_service.dart';

class WatchlistService {
  Future<List<Map<String, dynamic>>> fetchWatchlistData() async {
    try {
      // You can customize the IDs as needed
      final ids = ['bitcoin', 'ethereum', 'solana', 'matic-network'];
      return await SharedCoinGeckoService().getWatchlistCoins(ids);
    } catch (e) {
      print('Error fetching watchlist data: $e');
      return [];
    }
  }
}
