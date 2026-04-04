
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:myapp/src/features/transactions/transaction_provider.dart';
import 'package:myapp/src/features/goals/savings_goal_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildBalanceCard(context),
              const SizedBox(height: 20),
              _buildIncomeExpenseSummary(context),
              const SizedBox(height: 20),
              _buildSavingsGoalProgress(context),
              const SizedBox(height: 20),
              _buildWeeklySpendingChart(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context) {
    final transactionProvider = Provider.of<TransactionProvider>(context);
    final balance = transactionProvider.currentBalance;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text('Current Balance', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(
              '\$${balance.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: balance >= 0 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIncomeExpenseSummary(BuildContext context) {
    return Consumer<TransactionProvider>(
      builder: (context, transactionProvider, child) {
        final income = transactionProvider.totalIncome;
        final expenses = transactionProvider.totalExpenses;

        return Row(
          children: [
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text('Income', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 10),
                      Text(
                        '\$${income.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text('Expenses', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 10),
                      Text(
                        '\$${expenses.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSavingsGoalProgress(BuildContext context) {
    return Consumer<SavingsGoalProvider>(
      builder: (context, savingsGoalProvider, child) {
        final goal = savingsGoalProvider.savingsGoal;
        final progress = goal.currentAmount / goal.targetAmount;

        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Savings Goal: ${goal.title}', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                Text('Target: \$${goal.targetAmount.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(5),
                ),
                const SizedBox(height: 10),
                Text('Progress: ${(progress * 100).toStringAsFixed(1)}%', style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWeeklySpendingChart(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Weekly Spending', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100, // This should be dynamic based on data
                  barGroups: [
                    _makeGroupData(context, 0, 20),
                    _makeGroupData(context, 1, 30),
                    _makeGroupData(context, 2, 10),
                    _makeGroupData(context, 3, 50),
                    _makeGroupData(context, 4, 70),
                    _makeGroupData(context, 5, 15),
                    _makeGroupData(context, 6, 40),
                  ],
                  titlesData: FlTitlesData(
                     show: true,
                     rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                     topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                     bottomTitles: AxisTitles(
                       sideTitles: SideTitles(
                         showTitles: true,
                         getTitlesWidget: (value, meta) {
                           const style = TextStyle(
                             color: Colors.grey,
                             fontWeight: FontWeight.bold,
                             fontSize: 14,
                           );
                           Widget text;
                           switch (value.toInt()) {
                             case 0:
                               text = const Text('M', style: style);
                               break;
                             case 1:
                               text = const Text('T', style: style);
                               break;
                             case 2:
                               text = const Text('W', style: style);
                               break;
                             case 3:
                               text = const Text('T', style: style);
                               break;
                             case 4:
                               text = const Text('F', style: style);
                               break;
                             case 5:
                               text = const Text('S', style: style);
                               break;
                             case 6:
                               text = const Text('S', style: style);
                               break;
                             default:
                               text = const Text('', style: style);
                               break;
                           }
                            return SideTitleWidget(
                              meta: meta,
                             space: 16,
                             child: text,
                           );
                         },
                         reservedSize: 38,
                       ),
                     ),
                     leftTitles: AxisTitles(
                       sideTitles: SideTitles(
                         showTitles: true,
                         reservedSize: 28,
                         getTitlesWidget: (value, meta) {
                          if (value % 20 != 0) return Container();
                           return Text(
                             '\$${value.toInt()}',
                             style: const TextStyle(color: Colors.grey, fontSize: 12),
                             textAlign: TextAlign.left,
                           );
                         },
                       ),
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

  BarChartGroupData _makeGroupData(BuildContext context, int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: Theme.of(context).colorScheme.primary,
          width: 22,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
