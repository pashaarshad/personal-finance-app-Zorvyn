import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/goal_model.dart';
import '../services/hive_service.dart';

class GoalProvider extends ChangeNotifier {
  List<GoalModel> _goals = [];
  bool _isLoading = true;
  String? _error;

  List<GoalModel> get goals => List.unmodifiable(_goals);
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<GoalModel> get activeGoals =>
      _goals.where((g) => !g.isCompleted).toList();

  List<GoalModel> get completedGoals =>
      _goals.where((g) => g.isCompleted).toList();

  GoalModel? get primaryGoal => activeGoals.isNotEmpty ? activeGoals.first : null;

  double get totalSaved =>
      _goals.fold(0.0, (sum, g) => sum + g.currentAmount);

  double get totalTarget =>
      _goals.fold(0.0, (sum, g) => sum + g.targetAmount);

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    try {
      final maps = HiveService.getAllGoals();
      _goals = maps.map((m) => GoalModel.fromMap(m)).toList();
      
      if (_goals.isEmpty && HiveService.isFirstLaunch) {
        await _seedDemoGoals();
        await HiveService.setFirstLaunchDone();
      }
      _error = null;
    } catch (e) {
      _error = 'Failed to load goals: $e';
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addGoal(GoalModel goal) async {
    try {
      await HiveService.saveGoal(goal.id, goal.toMap());
      _goals.add(goal);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add goal: $e';
      notifyListeners();
    }
  }

  Future<void> updateGoal(GoalModel goal) async {
    try {
      await HiveService.saveGoal(goal.id, goal.toMap());
      final index = _goals.indexWhere((g) => g.id == goal.id);
      if (index != -1) {
        _goals[index] = goal;
      }
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update goal: $e';
      notifyListeners();
    }
  }

  Future<void> addContribution(String goalId, double amount) async {
    try {
      final index = _goals.indexWhere((g) => g.id == goalId);
      if (index == -1) return;

      final goal = _goals[index];
      final contribution = GoalContribution(
        id: const Uuid().v4(),
        amount: amount,
        date: DateTime.now(),
      );

      final updatedGoal = goal.copyWith(
        currentAmount: goal.currentAmount + amount,
        contributions: [...goal.contributions, contribution],
      );

      await HiveService.saveGoal(goalId, updatedGoal.toMap());
      _goals[index] = updatedGoal;
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add contribution: $e';
      notifyListeners();
    }
  }

  Future<void> deleteGoal(String id) async {
    try {
      await HiveService.deleteGoal(id);
      _goals.removeWhere((g) => g.id == id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete goal: $e';
      notifyListeners();
    }
  }

  Future<void> _seedDemoGoals() async {
    const uuid = Uuid();
    final now = DateTime.now();
    final demoGoals = [
      GoalModel(
        id: uuid.v4(),
        title: 'Emergency Fund',
        emoji: '🛡️',
        targetAmount: 50000,
        currentAmount: 36000,
        deadline: DateTime(now.year, now.month + 3, now.day),
        createdAt: now.subtract(const Duration(days: 60)),
        contributions: [
          GoalContribution(id: uuid.v4(), amount: 10000, date: now.subtract(const Duration(days: 55))),
          GoalContribution(id: uuid.v4(), amount: 8000, date: now.subtract(const Duration(days: 40))),
          GoalContribution(id: uuid.v4(), amount: 10000, date: now.subtract(const Duration(days: 25))),
          GoalContribution(id: uuid.v4(), amount: 8000, date: now.subtract(const Duration(days: 10))),
        ],
      ),
      GoalModel(
        id: uuid.v4(),
        title: 'New Laptop',
        emoji: '💻',
        targetAmount: 80000,
        currentAmount: 25000,
        deadline: DateTime(now.year, now.month + 6, now.day),
        createdAt: now.subtract(const Duration(days: 45)),
        contributions: [
          GoalContribution(id: uuid.v4(), amount: 15000, date: now.subtract(const Duration(days: 40))),
          GoalContribution(id: uuid.v4(), amount: 10000, date: now.subtract(const Duration(days: 20))),
        ],
      ),
      GoalModel(
        id: uuid.v4(),
        title: 'Goa Trip',
        emoji: '✈️',
        targetAmount: 30000,
        currentAmount: 8000,
        deadline: DateTime(now.year, now.month + 2, now.day),
        createdAt: now.subtract(const Duration(days: 30)),
        contributions: [
          GoalContribution(id: uuid.v4(), amount: 5000, date: now.subtract(const Duration(days: 25))),
          GoalContribution(id: uuid.v4(), amount: 3000, date: now.subtract(const Duration(days: 15))),
        ],
      ),
    ];

    for (final g in demoGoals) {
      await HiveService.saveGoal(g.id, g.toMap());
    }
    _goals = demoGoals;
  }
}
