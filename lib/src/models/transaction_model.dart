enum TransactionType { income, expense }

enum TransactionCategory {
  food('Food & Dining', '🍕'),
  transport('Transport', '🚗'),
  shopping('Shopping', '🛍️'),
  entertainment('Entertainment', '🎬'),
  health('Health', '💊'),
  education('Education', '📚'),
  bills('Bills & Utilities', '📄'),
  salary('Salary', '💰'),
  freelance('Freelance', '💼'),
  investment('Investment', '📈'),
  gift('Gift', '🎁'),
  groceries('Groceries', '🛒'),
  coffee('Coffee', '☕'),
  rent('Rent', '🏠'),
  subscription('Subscription', '📱'),
  other('Other', '📌');

  final String label;
  final String emoji;
  const TransactionCategory(this.label, this.emoji);
}

class TransactionModel {
  final String id;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
  final String? notes;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  TransactionModel copyWith({
    String? id,
    double? amount,
    TransactionType? type,
    TransactionCategory? category,
    DateTime? date,
    String? notes,
    DateTime? createdAt,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'type': type.index,
      'category': category.index,
      'date': date.toIso8601String(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<dynamic, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      amount: (map['amount'] as num).toDouble(),
      type: TransactionType.values[map['type'] as int],
      category: TransactionCategory.values[map['category'] as int],
      date: DateTime.parse(map['date'] as String),
      notes: map['notes'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
