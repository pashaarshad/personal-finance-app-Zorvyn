
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/goals/savings_goal_provider.dart';
import 'package:myapp/src/features/goals/edit_savings_goal_screen.dart';

class SavingsGoalScreen extends StatelessWidget {
  const SavingsGoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Savings Goals'),
      ),
      body: Consumer<SavingsGoalProvider>(
        builder: (context, savingsGoalProvider, child) {
          final goal = savingsGoalProvider.savingsGoal;
          final progress = goal.currentAmount / goal.targetAmount;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(goal.title, style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: 10),
                        Text('Target: \$${goal.targetAmount.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 20),
                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 15,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        const SizedBox(height: 10),
                        Text('${(progress * 100).toStringAsFixed(1)}% complete', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 10),
                        Text('\$${goal.currentAmount.toStringAsFixed(2)} of \$${goal.targetAmount.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleMedium),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const EditSavingsGoalScreen()),
                    );
                  },
                  child: const Text('Edit Goal'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
