import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/category_pie_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  final List<Expense> expenses;
  const AnalyticsScreen({super.key, required this.expenses});

  Map<String, double> _totalsByCategory() {
    final Map<String, double> map = {};
    for (final e in expenses) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final totals = _totalsByCategory();
    final overall = expenses.fold(0.0, (s, e) => s + e.amount);

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: expenses.isEmpty
          ? const Center(child: Text('No data yet. Add expenses first.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: ListTile(
                    title: const Text('Total Spent'),
                    trailing: Text(
                      '\$${overall.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                CategoryPieChart(totals: totals),
                const SizedBox(height: 16),
                const Text(
                  'By Category',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...totals.entries.map(
                  (e) => Card(
                    child: ListTile(
                      title: Text(e.key),
                      trailing: Text('\$${e.value.toStringAsFixed(2)}'),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
