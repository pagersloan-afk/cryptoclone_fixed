import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class PortfolioPerformanceCard extends StatelessWidget {
  final Map<String, dynamic> portfolio;

  const PortfolioPerformanceCard({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    final totalValue = (portfolio["total"] ?? 0).toDouble();
    final totalGrowth = (portfolio["totalGrowth"] ?? 0).toDouble();

    /// ------------------------------------------------------------
    /// EXPECTED STRUCTURE:
    /// portfolio["history"] = [
    ///   { "date": "2024-07-01", "value": 1.0 },
    ///   { "date": "2024-07-08", "value": 1.4 },
    ///   ...
    /// ]
    /// ------------------------------------------------------------
    final List<dynamic> history = portfolio["history"] ?? [];

    /// If no history exists, fallback to 5 dummy points
    final List<FlSpot> spots = [];
    final List<String> labels = [];

    if (history.isNotEmpty) {
      for (int i = 0; i < history.length; i++) {
        final item = history[i];

        // Parse date
        DateTime? dt;
        try {
          dt = DateTime.parse(item["date"]);
        } catch (_) {
          dt = DateTime.now();
        }

        // Format date label
        labels.add(DateFormat("MMM d").format(dt));

        // Parse value
        final value = (item["value"] ?? 0).toDouble();

        spots.add(FlSpot(i.toDouble(), value));
      }
    } else {
      // Fallback (but still meaningful)
      final now = DateTime.now();
      for (int i = 0; i < 5; i++) {
        labels.add(DateFormat("MMM d").format(now.add(Duration(days: i * 7))));
        spots.add(FlSpot(i.toDouble(), 1 + (i * 0.3)));
      }
    }

    final maxX = (labels.length - 1).toDouble();

    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: _luxuryCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.show_chart, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Portfolio Performance",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            "+${totalGrowth.toStringAsFixed(2)}% Total Growth",
            style: const TextStyle(fontSize: 12, color: Colors.greenAccent),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 160,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: maxX,
                minY: 0,
                maxY: _calculateMaxY(spots),
                lineTouchData: LineTouchData(
                  enabled: true,
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (spots) {
                      return spots.map((spot) {
                        return LineTooltipItem(
                          "${labels[spot.x.toInt()]}\n${spot.y.toStringAsFixed(2)}",
                          const TextStyle(
                            color: Colors.tealAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.white.withOpacity(0.05),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= labels.length) {
                          return const SizedBox.shrink();
                        }
                        return Text(
                          labels[index],
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 10,
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.tealAccent,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          Colors.tealAccent.withOpacity(0.35),
                          Colors.tealAccent.withOpacity(0.05),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    spots: spots,
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                currency.format(totalValue),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.tealAccent,
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/portfolio"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "View Portfolio",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  double _calculateMaxY(List<FlSpot> spots) {
    double max = 0;
    for (final s in spots) {
      if (s.y > max) max = s.y;
    }
    return max + 0.5;
  }

  BoxDecoration _luxuryCard() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.22),
          blurRadius: 32,
          spreadRadius: 1,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
}
