class TransactionModel {
  final String title;
  final double amount;
  final bool isExpense;
  final DateTime date;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.isExpense,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'isExpense': isExpense,
      'date': date.toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map map) {
    return TransactionModel(
      title: map['title'],
      amount: map['amount'],
      isExpense: map['isExpense'],
      date: DateTime.parse(map['date']),
    );
  }
}