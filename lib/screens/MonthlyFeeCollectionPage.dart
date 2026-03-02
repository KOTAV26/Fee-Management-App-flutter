import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MonthlyFeeCollectionPage extends StatelessWidget {
  const MonthlyFeeCollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<double> revenue = [
      20000,
      25000,
      18000,
      30000,
      27000,
      35000,
    ];

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // IMPORTANT
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Monthly Fee Collection",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // ✅ BEST SOLUTION: AspectRatio instead of fixed height
            AspectRatio(
              aspectRatio: 1.6, // automatically adjusts height
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: true),

                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 42,
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          const months = [
                            'Jan', 'Feb', 'Mar',
                            'Apr', 'May', 'Jun'
                          ];

                          if (value.toInt() >= months.length) {
                            return const SizedBox();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              months[value.toInt()],
                              style: const TextStyle(fontSize: 11),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  barGroups: List.generate(
                    revenue.length,
                    (index) => BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: revenue[index],
                          width: 14, // slightly reduced
                          borderRadius: BorderRadius.circular(6),
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}