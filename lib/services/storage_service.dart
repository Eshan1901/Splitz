import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:splitsmart/models/expense.dart';
import 'package:splitsmart/models/group.dart';

class StorageService {
  static const String _groupsKey = 'splitsmart_groups';
  static const String _expensesKey = 'splitsmart_expenses';

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Groups
  static Future<void> saveGroup(Group group) async {
    final groups = await getAllGroups();
    final index = groups.indexWhere((g) => g.id == group.id);
    if (index >= 0) {
      groups[index] = group;
    } else {
      groups.add(group);
    }
    await _saveGroups(groups);
  }

  static Future<List<Group>> getAllGroups() async {
    final data = _prefs.getString(_groupsKey);
    if (data == null) return [];
    final list = jsonDecode(data) as List;
    return list
        .map((e) => Group.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<Group?> getGroup(String id) async {
    final groups = await getAllGroups();
    try {
      return groups.firstWhere((g) => g.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<void> deleteGroup(String id) async {
    final groups = await getAllGroups();
    groups.removeWhere((g) => g.id == id);
    await _saveGroups(groups);

    // Also delete all expenses in this group
    final expenses = await getExpensesForGroup(id);
    for (final expense in expenses) {
      await deleteExpense(expense.id);
    }
  }

  static Future<void> _saveGroups(List<Group> groups) async {
    final jsonData =
        jsonEncode(groups.map((g) => g.toJson()).toList());
    await _prefs.setString(_groupsKey, jsonData);
  }

  // Expenses
  static Future<void> saveExpense(Expense expense) async {
    final expenses = await getAllExpenses();
    final index = expenses.indexWhere((e) => e.id == expense.id);
    if (index >= 0) {
      expenses[index] = expense;
    } else {
      expenses.add(expense);
    }
    await _saveExpenses(expenses);
  }

  static Future<List<Expense>> getAllExpenses() async {
    final data = _prefs.getString(_expensesKey);
    if (data == null) return [];
    final list = jsonDecode(data) as List;
    return list
        .map((e) => Expense.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<List<Expense>> getExpensesForGroup(String groupId) async {
    final expenses = await getAllExpenses();
    return expenses.where((e) => e.groupId == groupId).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  static Future<void> deleteExpense(String id) async {
    final expenses = await getAllExpenses();
    expenses.removeWhere((e) => e.id == id);
    await _saveExpenses(expenses);
  }

  static Future<void> _saveExpenses(List<Expense> expenses) async {
    final jsonData =
        jsonEncode(expenses.map((e) => e.toJson()).toList());
    await _prefs.setString(_expensesKey, jsonData);
  }

  static Future<void> clearAllData() async {
    await _prefs.remove(_groupsKey);
    await _prefs.remove(_expensesKey);
  }
}
