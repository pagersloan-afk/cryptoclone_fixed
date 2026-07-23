import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class PortfolioPerformanceCard extends StatelessWidget {
  final double growthPercent;
  final double totalValue;

  const PortfolioPerformanceCard({
    super.key,
    required this.growthPercent,
    required this.totalValue,
  });

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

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
            "+${growthPercent.toStringAsFixed(2)}% Total Growth",
            style: const TextStyle(fontSize: 12, color: Colors.greenAccent),
          ),

          const SizedBox(height: 20),

          // ⭐ REAL LINE CHART
          SizedBox(
            height: 140,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.tealAccent,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                    spots: const [
                      FlSpot(0, 1),
                      FlSpot(1, 1.4),
                      FlSpot(2, 1.2),
                      FlSpot(3, 1.8),
                      FlSpot(4, 2.4),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          Text(
            currency.format(totalValue),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.tealAccent,
            ),
          ),
        ],
      ),
    );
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
