import 'package:hive_flutter/hive_flutter.dart';
import '../utils/constants.dart';

class HiveService {
  HiveService._();

  static late Box _transactionsBox;
  static late Box _goalsBox;
  static late Box _settingsBox;

  static Box get transactionsBox => _transactionsBox;
  static Box get goalsBox => _goalsBox;
  static Box get settingsBox => _settingsBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    _transactionsBox = await Hive.openBox(AppConstants.transactionsBox);
    _goalsBox = await Hive.openBox(AppConstants.goalsBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
  }

  // Transaction CRUD
  static Future<void> saveTransaction(String id, Map<String, dynamic> data) async {
    await _transactionsBox.put(id, data);
  }

  static Map<dynamic, dynamic>? getTransaction(String id) {
    return _transactionsBox.get(id) as Map<dynamic, dynamic>?;
  }

  static List<Map<dynamic, dynamic>> getAllTransactions() {
    return _transactionsBox.values
        .map((e) => e as Map<dynamic, dynamic>)
        .toList();
  }

  static Future<void> deleteTransaction(String id) async {
    await _transactionsBox.delete(id);
  }

  // Goal CRUD
  static Future<void> saveGoal(String id, Map<String, dynamic> data) async {
    await _goalsBox.put(id, data);
  }

  static List<Map<dynamic, dynamic>> getAllGoals() {
    return _goalsBox.values
        .map((e) => e as Map<dynamic, dynamic>)
        .toList();
  }

  static Future<void> deleteGoal(String id) async {
    await _goalsBox.delete(id);
  }

  // Settings
  static Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  static dynamic getSetting(String key, {dynamic defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue);
  }

  static bool get isFirstLaunch {
    return _settingsBox.get(AppConstants.keyFirstLaunch, defaultValue: true) as bool;
  }

  static Future<void> setFirstLaunchDone() async {
    await _settingsBox.put(AppConstants.keyFirstLaunch, false);
  }
}
