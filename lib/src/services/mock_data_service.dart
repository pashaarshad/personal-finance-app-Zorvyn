
import 'package:myapp/src/common/models/transaction.dart';
import 'package:myapp/src/common/models/savings_goal.dart';

class MockDataService {
  final List<Transaction> _transactions = [
    Transaction(id: '1', amount: 1000, type: TransactionType.income, category: 'Salary', date: DateTime.now()),
    Transaction(id: '2', amount: 25, type: TransactionType.expense, category: 'Groceries', date: DateTime.now().subtract(const Duration(days: 1))),
    Transaction(id: '3', amount: 50, type: TransactionType.expense, category: 'Transport', date: DateTime.now().subtract(const Duration(days: 2))),
    Transaction(id: '4', amount: 12, type: TransactionType.expense, category: 'Coffee', date: DateTime.now().subtract(const Duration(days: 2))),
  ];

  final SavingsGoal _savingsGoal = SavingsGoal(id: '1', title: 'New Laptop', targetAmount: 1500, currentAmount: 300);

  List<Transaction> get transactions => _transactions;
  SavingsGoal get savingsGoal => _savingsGoal;

  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
  }

  void updateTransaction(Transaction transaction) {
    final index = _transactions.indexWhere((t) => t.id == transaction.id);
    if (index != -1) {
      _transactions[index] = transaction;
    }
  }

  void deleteTransaction(String id) {
    _transactions.removeWhere((t) => t.id == id);
  }

  void updateSavingsGoal(SavingsGoal goal) {
    // In a real app, you would have a list of goals.
    // For this mock service, we only have one.
  }
}
