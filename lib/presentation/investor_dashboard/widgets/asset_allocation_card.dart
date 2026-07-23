import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AssetAllocationCard extends StatelessWidget {
  final Map<String, dynamic> allocation;

  const AssetAllocationCard({super.key, required this.allocation});

  @override
  Widget build(BuildContext context) {
    // Convert Firestore values safely
    final double consumer = _toDouble(allocation["consumerLoans"]);
    final double sme = _toDouble(allocation["smeLoans"]);
    final double realEstate = _toDouble(allocation["realEstate"]);
    final double renewable = _toDouble(allocation["renewableEnergy"]);
    final double others = _toDouble(allocation["others"]);

    // If all values are zero → use placeholder values
    final bool noData = (consumer + sme + realEstate + renewable + others) == 0;

    final double pConsumer = noData ? 40 : consumer;
    final double pSme = noData ? 30 : sme;
    final double pRealEstate = noData ? 15 : realEstate;
    final double pRenewable = noData ? 10 : renewable;
    final double pOthers = noData ? 5 : others;

    return Container(
      height: 330,
      padding: const EdgeInsets.all(20),
      decoration: _tealCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITLE
          const Row(
            children: [
              Icon(Icons.pie_chart, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                "Asset Allocation",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          const Text(
            "Diversified across high-performing assets",
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),

          const SizedBox(height: 20),

          // DONUT + LEGEND ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DONUT CHART
              SizedBox(
                width: 150,
                height: 150,
                child: PieChart(
                  PieChartData(
                    centerSpaceRadius: 40,
                    sectionsSpace: 1,
                    sections: [
                      PieChartSectionData(
                        value: pConsumer,
                        color: Colors.tealAccent.withOpacity(0.90),
                        radius: 45,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: pSme,
                        color: Colors.tealAccent.withOpacity(0.75),
                        radius: 45,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: pRealEstate,
                        color: Colors.tealAccent.withOpacity(0.60),
                        radius: 45,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: pRenewable,
                        color: Colors.tealAccent.withOpacity(0.45),
                        radius: 45,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: pOthers,
                        color: Colors.tealAccent.withOpacity(0.30),
                        radius: 45,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 20),

              // LEGEND
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _LegendItem(
                      color: Colors.tealAccent.withOpacity(0.90),
                      label: "Consumer Loans",
                      percent: "${pConsumer.toStringAsFixed(0)}%",
                    ),
                    const SizedBox(height: 10),
                    _LegendItem(
                      color: Colors.tealAccent.withOpacity(0.75),
                      label: "SME Loans",
                      percent: "${pSme.toStringAsFixed(0)}%",
                    ),
                    const SizedBox(height: 10),
                    _LegendItem(
                      color: Colors.tealAccent.withOpacity(0.60),
                      label: "Real Estate",
                      percent: "${pRealEstate.toStringAsFixed(0)}%",
                    ),
                    const SizedBox(height: 10),
                    _LegendItem(
                      color: Colors.tealAccent.withOpacity(0.45),
                      label: "Renewable Energy",
                      percent: "${pRenewable.toStringAsFixed(0)}%",
                    ),
                    const SizedBox(height: 10),
                    _LegendItem(
                      color: Colors.tealAccent.withOpacity(0.30),
                      label: "Others",
                      percent: "${pOthers.toStringAsFixed(0)}%",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Convert Firestore dynamic values to double safely
  double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  // Teal GiftPay card theme
  BoxDecoration _tealCard() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F), Color(0xFF0F1536)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: Colors.tealAccent.withOpacity(0.20),
        width: 1.2,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.25),
          blurRadius: 32,
          spreadRadius: 1,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }
}

// LEGEND ITEM WIDGET
class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String percent;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ),
        Text(
          percent,
          style: const TextStyle(color: Colors.white, fontSize: 13),
        ),
      ],
    );
  }
}
