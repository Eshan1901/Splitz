enum ExpenseCategory {
  food,
  travel,
  accommodation,
  entertainment,
  utilities,
  shopping,
  other,
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get displayName {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.travel:
        return 'Travel';
      case ExpenseCategory.accommodation:
        return 'Accommodation';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.utilities:
        return 'Utilities';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.other:
        return 'Other';
    }
  }

  String get icon {
    switch (this) {
      case ExpenseCategory.food:
        return '🍽️';
      case ExpenseCategory.travel:
        return '✈️';
      case ExpenseCategory.accommodation:
        return '🏨';
      case ExpenseCategory.entertainment:
        return '🎬';
      case ExpenseCategory.utilities:
        return '💡';
      case ExpenseCategory.shopping:
        return '🛍️';
      case ExpenseCategory.other:
        return '📌';
    }
  }
}

class Expense {

  Expense({
    required this.id,
    required this.groupId,
    required this.description,
    required this.amount,
    required this.paidBy,
    required this.splitAmong,
    required this.category,
    required this.timestamp,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      description: json['description'] as String,
      amount: json['amount'] as double,
      paidBy: json['paidBy'] as String,
      splitAmong: List<String>.from(json['splitAmong'] as List),
      category: ExpenseCategory.values.firstWhere(
        (e) => e.toString() == 'ExpenseCategory.${json['category']}',
        orElse: () => ExpenseCategory.other,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
  final String id;
  final String groupId;
  final String description;
  final double amount;
  final String paidBy; // User ID
  final List<String> splitAmong; // List of User IDs
  final ExpenseCategory category;
  final DateTime timestamp;

  double getSharePerPerson() => amount / splitAmong.length;

  Map<String, dynamic> toJson() => {
      'id': id,
      'groupId': groupId,
      'description': description,
      'amount': amount,
      'paidBy': paidBy,
      'splitAmong': splitAmong,
      'category': category.toString().split('.').last,
      'timestamp': timestamp.toIso8601String(),
    };

  Expense copyWith({
    String? id,
    String? groupId,
    String? description,
    double? amount,
    String? paidBy,
    List<String>? splitAmong,
    ExpenseCategory? category,
    DateTime? timestamp,
  }) => Expense(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      paidBy: paidBy ?? this.paidBy,
      splitAmong: splitAmong ?? this.splitAmong,
      category: category ?? this.category,
      timestamp: timestamp ?? this.timestamp,
    );

  @override
  String toString() =>
      'Expense(id: $id, description: $description, amount: $amount)';
}
