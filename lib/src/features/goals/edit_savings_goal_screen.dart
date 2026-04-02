
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/common/models/savings_goal.dart';
import 'package:myapp/src/features/goals/savings_goal_provider.dart';

class EditSavingsGoalScreen extends StatefulWidget {
  const EditSavingsGoalScreen({super.key});

  @override
  _EditSavingsGoalScreenState createState() => _EditSavingsGoalScreenState();
}

class _EditSavingsGoalScreenState extends State<EditSavingsGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _targetAmountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final savingsGoal = Provider.of<SavingsGoalProvider>(context, listen: false).savingsGoal;
    _titleController.text = savingsGoal.title;
    _targetAmountController.text = savingsGoal.targetAmount.toString();
  }

  void _submitData() {
    if (_formKey.currentState!.validate()) {
      final newGoal = SavingsGoal(
        id: '1', // Assuming a single savings goal for now
        title: _titleController.text,
        targetAmount: double.parse(_targetAmountController.text),
        currentAmount: Provider.of<SavingsGoalProvider>(context, listen: false).savingsGoal.currentAmount,
      );
      Provider.of<SavingsGoalProvider>(context, listen: false).updateSavingsGoal(newGoal);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Savings Goal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Goal Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title.';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _targetAmountController,
                decoration: const InputDecoration(labelText: 'Target Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount.';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitData,
                child: const Text('Save Goal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
