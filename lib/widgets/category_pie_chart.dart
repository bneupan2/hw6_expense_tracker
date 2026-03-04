import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CategoryPieChart extends StatelessWidget {
  final Map<String, double> totals;
  const CategoryPieChart({super.key, required this.totals});

  @override
  Widget build(BuildContext context) {
    final totalSum = totals.values.fold(0.0, (s, v) => s + v);

    final keys = totals.keys.toList();
    final values = totals.values.toList();

    // Use theme colors without hardcoding custom colors
    final scheme = Theme.of(context).colorScheme;
    final palette = <Color>[
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      scheme.primaryContainer,
      scheme.secondaryContainer,
      scheme.tertiaryContainer,
    ];

    return AspectRatio(
      aspectRatio: 1.3,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              const Text(
                'Spending Breakdown',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 40,
                    sections: List.generate(keys.length, (i) {
                      final value = values[i];
                      final percent = totalSum == 0
                          ? 0
                          : (value / totalSum) * 100;

                      return PieChartSectionData(
                        value: value,
                        title: '${percent.toStringAsFixed(0)}%',
                        radius: 70,
                        color: palette[i % palette.length],
                        titleStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 6,
                children: List.generate(keys.length, (i) {
                  final color = palette[i % palette.length];
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(keys[i]),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
