import 'package:splitsmart/models/balance.dart';
import 'package:splitsmart/models/expense.dart';
import 'package:splitsmart/models/user.dart';

class SettlementService {
  /// Calculate balances for all users in a group based on expenses
  static List<Balance> calculateBalances(
    List<User> members,
    List<Expense> expenses,
  ) {
    // Initialize balances map: userId -> balance
    final Map<String, double> balances = {};
    for (final user in members) {
      balances[user.id] = 0;
    }

    // Process each expense
    for (final expense in expenses) {
      final sharePerPerson = expense.getSharePerPerson();

      // Credit the person who paid
      balances[expense.paidBy] = (balances[expense.paidBy] ?? 0) + expense.amount;

      // Debit each person in the split
      for (final userId in expense.splitAmong) {
        balances[userId] = (balances[userId] ?? 0) - sharePerPerson;
      }
    }

    // Convert to Balance objects
    final List<Balance> result = [];
    for (final user in members) {
      final balance = balances[user.id] ?? 0;
      if (balance.abs() >= 0.01) {
        // Only include non-zero balances
        result.add(Balance(
          userId: user.id,
          userName: user.name,
          balance: balance,
        ));
      }
    }

    return result..sort((a, b) => b.balance.compareTo(a.balance));
  }

  /// Calculate minimum transactions to settle all debts
  /// Uses a greedy algorithm to minimize the number of transactions
  static List<Settlement> calculateSettlements(List<Balance> balances) {
    final settlements = <Settlement>[];

    // Create mutable copies
    final creditors = balances
        .where((b) => b.isOwed)
        .map((b) => _MutableBalance(b.userId, b.userName, b.balance))
        .toList();
    final debtors = balances
        .where((b) => !b.isOwed)
        .map((b) => _MutableBalance(b.userId, b.userName, -b.balance))
        .toList();

    // Match creditors with debtors
    while (creditors.isNotEmpty && debtors.isNotEmpty) {
      final creditor = creditors[0];
      final debtor = debtors[0];

      final amount = creditor.balance < debtor.balance
          ? creditor.balance
          : debtor.balance;

      settlements.add(Settlement(
        fromUserId: debtor.userId,
        fromUserName: debtor.userName,
        toUserId: creditor.userId,
        toUserName: creditor.userName,
        amount: amount,
      ));

      creditor.balance -= amount;
      debtor.balance -= amount;

      if (creditor.balance < 0.01) {
        creditors.removeAt(0);
      }
      if (debtor.balance < 0.01) {
        debtors.removeAt(0);
      }
    }

    return settlements;
  }

  /// Get user's personal balance summary
  static Balance? getUserBalance(String userId, List<Balance> balances) {
    try {
      return balances.firstWhere((b) => b.userId == userId);
    } catch (e) {
      return null;
    }
  }
}

class _MutableBalance {

  _MutableBalance(this.userId, this.userName, this.balance);
  final String userId;
  final String userName;
  double balance;
}
