
import 'package:flutter/material.dart';
import 'package:myapp/src/common/models/savings_goal.dart';
import 'package:myapp/src/services/mock_data_service.dart';

class SavingsGoalProvider with ChangeNotifier {
  final MockDataService _dataService = MockDataService();

  SavingsGoal get savingsGoal => _dataService.savingsGoal;

  void updateSavingsGoal(SavingsGoal goal) {
    _dataService.updateSavingsGoal(goal);
    notifyListeners();
  }
}

