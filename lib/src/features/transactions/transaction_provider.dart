
import 'package:flutter/material.dart';
import 'package:myapp/src/common/models/transaction.dart';
import 'package:myapp/src/services/mock_data_service.dart';

class TransactionProvider with ChangeNotifier {
  final MockDataService _dataService = MockDataService();

  List<Transaction> get transactions => _dataService.transactions;

  void addTransaction(Transaction transaction) {
    _dataService.addTransaction(transaction);
    notifyListeners();
  }

  void updateTransaction(Transaction transaction) {
    _dataService.updateTransaction(transaction);
    notifyListeners();
  }

  void deleteTransaction(String id) {
    _dataService.deleteTransaction(id);
    notifyListeners();
  }

  double get totalIncome => transactions.where((t) => t.type == TransactionType.income).fold(0, (sum, t) => sum + t.amount);
  double get totalExpenses => transactions.where((t) => t.type == TransactionType.expense).fold(0, (sum, t) => sum + t.amount);
  double get currentBalance => totalIncome - totalExpenses;

  Map<String, double> get spendingByCategory {
    final Map<String, double> result = {};
    for (final t in transactions.where((t) => t.type == TransactionType.expense)) {
      result[t.category] = (result[t.category] ?? 0) + t.amount;
    }
    return result;
  }
}
