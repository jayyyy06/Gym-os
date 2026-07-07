import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class WeeklyChart extends StatelessWidget {
  const WeeklyChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: BarChart(
        BarChartData(
          maxY: 5,

          borderData: FlBorderData(
            show: false,
          ),

          gridData: const FlGridData(
            show: false,
          ),

          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {

                  const days = [
                    "M",
                    "T",
                    "W",
                    "T",
                    "F",
                    "S",
                    "S",
                  ];

                  return Text(
                    days[value.toInt()],
                    style: TextStyle(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  );
                },
              ),
            ),
          ),

          barGroups: [

            makeBar(0, 3),
            makeBar(1, 4),
            makeBar(2, 2),
            makeBar(3, 5),
            makeBar(4, 3),
            makeBar(5, 1),
            makeBar(6, 4),

          ],
        ),
      ),
    );
  }


  BarChartGroupData makeBar(
    int x,
    double value,
  ) {

    return BarChartGroupData(
      x: x,
      barRods: [

        BarChartRodData(
          toY: value,
          width: 14,
          borderRadius: BorderRadius.circular(8),
          color: const Color(0xFFFF8C00),
        ),

      ],
    );
  }
}