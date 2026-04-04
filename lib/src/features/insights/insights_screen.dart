
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:myapp/src/features/transactions/transaction_provider.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, transactionProvider, child) {
          final spendingByCategory = transactionProvider.spendingByCategory;
          final List<Color> colors = [
            Colors.blue,
            Colors.red,
            Colors.green,
            Colors.orange,
            Colors.purple,
            Colors.teal,
          ];
          int i = 0;
          final List<PieChartSectionData> sections = [];
          spendingByCategory.forEach((category, amount) {
            sections.add(
              PieChartSectionData(
                value: amount,
                title: category,
                color: colors[i % colors.length],
                radius: 100,
                titleStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            );
            i++;
          });

          return Column(
            children: [
              SizedBox(
                height: 300,
                child: PieChart(
                  PieChartData(
                    sections: sections,
                    sectionsSpace: 2,
                    centerSpaceRadius: 40,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: spendingByCategory.length,
                  itemBuilder: (context, index) {
                    final category = spendingByCategory.keys.elementAt(index);
                    final amount = spendingByCategory[category]!;
                    return ListTile(
                      title: Text(category),
                      trailing: Text('\$${amount.toStringAsFixed(2)}'),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
