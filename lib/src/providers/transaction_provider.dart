import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/transaction_model.dart';
import '../services/hive_service.dart';

class TransactionProvider extends ChangeNotifier {
  List<TransactionModel> _transactions = [];
  bool _isLoading = true;
  String? _error;

  List<TransactionModel> get transactions => List.unmodifiable(_transactions);
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Computed getters
  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpenses => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpenses;

  List<TransactionModel> get recentTransactions {
    final sorted = List<TransactionModel>.from(_transactions)
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(5).toList();
  }

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    try {
      final maps = HiveService.getAllTransactions();
      _transactions = maps.map((m) => TransactionModel.fromMap(m)).toList();
      _transactions.sort((a, b) => b.date.compareTo(a.date));

      // Seed demo data on first launch
      if (_transactions.isEmpty && HiveService.isFirstLaunch) {
        await _seedDemoData();
      }
      _error = null;
    } catch (e) {
      _error = 'Failed to load transactions: $e';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    try {
      await HiveService.saveTransaction(transaction.id, transaction.toMap());
      _transactions.insert(0, transaction);
      _transactions.sort((a, b) => b.date.compareTo(a.date));
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add transaction: $e';
      notifyListeners();
    }
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    try {
      await HiveService.saveTransaction(transaction.id, transaction.toMap());
      final index = _transactions.indexWhere((t) => t.id == transaction.id);
      if (index != -1) {
        _transactions[index] = transaction;
        _transactions.sort((a, b) => b.date.compareTo(a.date));
      }
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update transaction: $e';
      notifyListeners();
    }
  }

  Future<void> deleteTransaction(String id) async {
    try {
      await HiveService.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete transaction: $e';
      notifyListeners();
    }
  }

  // Filtering
  List<TransactionModel> getFiltered({
    TransactionType? type,
    TransactionCategory? category,
    DateTime? startDate,
    DateTime? endDate,
    String? searchQuery,
  }) {
    var filtered = List<TransactionModel>.from(_transactions);

    if (type != null) {
      filtered = filtered.where((t) => t.type == type).toList();
    }
    if (category != null) {
      filtered = filtered.where((t) => t.category == category).toList();
    }
    if (startDate != null) {
      filtered = filtered.where((t) => !t.date.isBefore(startDate)).toList();
    }
    if (endDate != null) {
      filtered = filtered
          .where((t) => !t.date.isAfter(endDate.add(const Duration(days: 1))))
          .toList();
    }
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final q = searchQuery.toLowerCase();
      filtered = filtered.where((t) {
        return t.category.label.toLowerCase().contains(q) ||
            (t.notes?.toLowerCase().contains(q) ?? false) ||
            t.amount.toString().contains(q);
      }).toList();
    }
    return filtered;
  }

  // Chart data helpers
  Map<String, double> getWeeklySpending() {
    final now = DateTime.now();
    final Map<String, double> weekly = {};
    for (int i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      final dayKey = _dayName(day);
      weekly[dayKey] = 0;
    }
    for (final t in _transactions) {
      if (t.type == TransactionType.expense) {
        final diff = now.difference(t.date).inDays;
        if (diff >= 0 && diff < 7) {
          final dayKey = _dayName(t.date);
          weekly[dayKey] = (weekly[dayKey] ?? 0) + t.amount;
        }
      }
    }
    return weekly;
  }

  Map<TransactionCategory, double> getCategoryBreakdown() {
    final Map<TransactionCategory, double> breakdown = {};
    for (final t in _transactions) {
      if (t.type == TransactionType.expense) {
        breakdown[t.category] = (breakdown[t.category] ?? 0) + t.amount;
      }
    }
    return Map.fromEntries(
      breakdown.entries.toList()..sort((a, b) => b.value.compareTo(a.value)),
    );
  }

  MapEntry<TransactionCategory, double>? get topSpendingCategory {
    final breakdown = getCategoryBreakdown();
    if (breakdown.isEmpty) return null;
    return breakdown.entries.first;
  }

  double getThisWeekSpending() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return _transactions
        .where((t) =>
            t.type == TransactionType.expense &&
            !t.date.isBefore(DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day)))
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double getLastWeekSpending() {
    final now = DateTime.now();
    final startOfThisWeek = now.subtract(Duration(days: now.weekday - 1));
    final startOfLastWeek = startOfThisWeek.subtract(const Duration(days: 7));
    return _transactions
        .where((t) =>
            t.type == TransactionType.expense &&
            !t.date.isBefore(DateTime(startOfLastWeek.year, startOfLastWeek.month, startOfLastWeek.day)) &&
            t.date.isBefore(DateTime(startOfThisWeek.year, startOfThisWeek.month, startOfThisWeek.day)))
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  Map<String, double> getMonthlyTrend() {
    final Map<String, double> monthly = {};
    final now = DateTime.now();
    for (int i = 5; i >= 0; i--) {
      final month = DateTime(now.year, now.month - i, 1);
      final monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      final key = monthNames[month.month - 1];
      monthly[key] = 0;
    }
    for (final t in _transactions) {
      if (t.type == TransactionType.expense) {
        final monthDiff = (now.year - t.date.year) * 12 + now.month - t.date.month;
        if (monthDiff >= 0 && monthDiff < 6) {
          final monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
          final key = monthNames[t.date.month - 1];
          monthly[key] = (monthly[key] ?? 0) + t.amount;
        }
      }
    }
    return monthly;
  }

  double get averageDailySpend {
    if (_transactions.isEmpty) return 0;
    final expenses = _transactions.where((t) => t.type == TransactionType.expense).toList();
    if (expenses.isEmpty) return 0;
    final totalDays = DateTime.now().difference(expenses.last.date).inDays + 1;
    return totalExpenses / (totalDays > 0 ? totalDays : 1);
  }

  String _dayName(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  Future<void> _seedDemoData() async {
    const uuid = Uuid();
    final now = DateTime.now();
    final demoTransactions = [
      TransactionModel(
        id: uuid.v4(), amount: 50000, type: TransactionType.income,
        category: TransactionCategory.salary, date: now.subtract(const Duration(days: 25)),
        notes: 'Monthly salary credited',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 12000, type: TransactionType.income,
        category: TransactionCategory.freelance, date: now.subtract(const Duration(days: 18)),
        notes: 'Freelance web design project',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 2000, type: TransactionType.income,
        category: TransactionCategory.gift, date: now.subtract(const Duration(days: 10)),
        notes: 'Birthday gift from friend',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 5000, type: TransactionType.income,
        category: TransactionCategory.investment, date: now.subtract(const Duration(days: 5)),
        notes: 'Dividend payout',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 3500, type: TransactionType.expense,
        category: TransactionCategory.groceries, date: now.subtract(const Duration(days: 22)),
        notes: 'Monthly grocery shopping',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 1200, type: TransactionType.expense,
        category: TransactionCategory.food, date: now.subtract(const Duration(days: 20)),
        notes: 'Dinner at Italian restaurant',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 800, type: TransactionType.expense,
        category: TransactionCategory.transport, date: now.subtract(const Duration(days: 17)),
        notes: 'Uber rides this week',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 2100, type: TransactionType.expense,
        category: TransactionCategory.bills, date: now.subtract(const Duration(days: 15)),
        notes: 'Electricity bill payment',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 999, type: TransactionType.expense,
        category: TransactionCategory.subscription, date: now.subtract(const Duration(days: 14)),
        notes: 'Netflix + Spotify subscriptions',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 1500, type: TransactionType.expense,
        category: TransactionCategory.health, date: now.subtract(const Duration(days: 12)),
        notes: 'Gym membership renewal',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 350, type: TransactionType.expense,
        category: TransactionCategory.coffee, date: now.subtract(const Duration(days: 8)),
        notes: 'Starbucks coffee & pastry',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 4500, type: TransactionType.expense,
        category: TransactionCategory.shopping, date: now.subtract(const Duration(days: 7)),
        notes: 'New running shoes from Nike',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 750, type: TransactionType.expense,
        category: TransactionCategory.health, date: now.subtract(const Duration(days: 6)),
        notes: 'Medicine and vitamins',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 500, type: TransactionType.expense,
        category: TransactionCategory.entertainment, date: now.subtract(const Duration(days: 4)),
        notes: 'Movie tickets - Avengers',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 599, type: TransactionType.expense,
        category: TransactionCategory.education, date: now.subtract(const Duration(days: 3)),
        notes: 'Udemy course - Flutter Advanced',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 499, type: TransactionType.expense,
        category: TransactionCategory.subscription, date: now.subtract(const Duration(days: 2)),
        notes: 'Phone recharge',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 1800, type: TransactionType.expense,
        category: TransactionCategory.food, date: now.subtract(const Duration(days: 1)),
        notes: 'Weekend brunch with friends',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 200, type: TransactionType.expense,
        category: TransactionCategory.coffee, date: now,
        notes: 'Morning coffee',
      ),
      TransactionModel(
        id: uuid.v4(), amount: 15000, type: TransactionType.expense,
        category: TransactionCategory.rent, date: now.subtract(const Duration(days: 24)),
        notes: 'Monthly house rent',
      ),
    ];

    for (final t in demoTransactions) {
      await HiveService.saveTransaction(t.id, t.toMap());
    }
    _transactions = demoTransactions;
    _transactions.sort((a, b) => b.date.compareTo(a.date));
  }
}
