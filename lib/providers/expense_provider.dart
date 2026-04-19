import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:splitsmart/models/expense.dart';
import 'package:splitsmart/services/storage_service.dart';

// All expenses provider
final expensesProvider = StateNotifierProvider<ExpensesNotifier, AsyncValue<List<Expense>>>((ref) => ExpensesNotifier());

class ExpensesNotifier extends StateNotifier<AsyncValue<List<Expense>>> {
  ExpensesNotifier() : super(const AsyncValue.loading()) {
    loadExpenses();
  }

  Future<void> loadExpenses() async {
    state = const AsyncValue.loading();
    try {
      final expenses = await StorageService.getAllExpenses();
      state = AsyncValue.data(expenses);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addExpense(
    String groupId,
    String description,
    double amount,
    String paidBy,
    List<String> splitAmong,
    ExpenseCategory category,
  ) async {
    final newExpense = Expense(
      id: const Uuid().v4(),
      groupId: groupId,
      description: description,
      amount: amount,
      paidBy: paidBy,
      splitAmong: splitAmong,
      category: category,
      timestamp: DateTime.now(),
    );

    await StorageService.saveExpense(newExpense);
    await loadExpenses();
  }

  Future<void> deleteExpense(String id) async {
    await StorageService.deleteExpense(id);
    await loadExpenses();
  }
}

// Expenses for a specific group - watches expensesProvider to update in real-time
final groupExpensesProvider =
    FutureProvider.family<List<Expense>, String>((ref, groupId) async {
  // Watch the global expenses to trigger updates
  final allExpensesAsync = ref.watch(expensesProvider);
  
  final allExpenses = await allExpensesAsync.when(
    data: (expenses) => Future.value(expenses),
    loading: () => Future.delayed(const Duration(milliseconds: 100), () => <Expense>[]),
    error: (error, stackTrace) => Future.value(<Expense>[]),
  );
  
  return allExpenses.where((e) => e.groupId == groupId).toList();
});
