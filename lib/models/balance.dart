class Balance { // Positive = they are owed, Negative = they owe

  Balance({
    required this.userId,
    required this.userName,
    required this.balance,
  });

  factory Balance.fromJson(Map<String, dynamic> json) {
    return Balance(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      balance: json['balance'] as double,
    );
  }
  final String userId;
  final String userName;
  final double balance;

  bool get isSettled => balance.abs() < 0.01; // Considering floating point errors
  bool get isOwed => balance > 0;

  Map<String, dynamic> toJson() => {
      'userId': userId,
      'userName': userName,
      'balance': balance,
    };

  @override
  String toString() =>
      'Balance(userId: $userId, userName: $userName, balance: $balance)';
}

class Settlement {

  Settlement({
    required this.fromUserId,
    required this.fromUserName,
    required this.toUserId,
    required this.toUserName,
    required this.amount,
  });

  factory Settlement.fromJson(Map<String, dynamic> json) {
    return Settlement(
      fromUserId: json['fromUserId'] as String,
      fromUserName: json['fromUserName'] as String,
      toUserId: json['toUserId'] as String,
      toUserName: json['toUserName'] as String,
      amount: json['amount'] as double,
    );
  }
  final String fromUserId;
  final String fromUserName;
  final String toUserId;
  final String toUserName;
  final double amount;

  Map<String, dynamic> toJson() => {
      'fromUserId': fromUserId,
      'fromUserName': fromUserName,
      'toUserId': toUserId,
      'toUserName': toUserName,
      'amount': amount,
    };

  @override
  String toString() =>
      'Settlement($fromUserName owes $toUserName: $amount)';
}
