enum TransactionType { income, expense }

enum TransactionCategory {
  food('Food & Dining', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=200&q=80&auto=format&fit=crop'),
  transport('Transport', 'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?w=200&q=80&auto=format&fit=crop'),
  shopping('Shopping', 'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=200&q=80&auto=format&fit=crop'),
  entertainment('Entertainment', 'https://images.unsplash.com/photo-1603190287605-e6ade32fa852?w=200&q=80&auto=format&fit=crop'),
  health('Health', 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?w=200&q=80&auto=format&fit=crop'),
  education('Education', 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?w=200&q=80&auto=format&fit=crop'),
  bills('Bills & Utilities', 'https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?w=200&q=80&auto=format&fit=crop'),
  salary('Salary', 'https://images.unsplash.com/photo-1580519542036-ed47f3e42c26?w=200&q=80&auto=format&fit=crop'),
  freelance('Freelance', 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=200&q=80&auto=format&fit=crop'),
  investment('Investment', 'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?w=200&q=80&auto=format&fit=crop'),
  gift('Gift', 'https://images.unsplash.com/photo-1549465220-1a8b9238cd48?w=200&q=80&auto=format&fit=crop'),
  groceries('Groceries', 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=200&q=80&auto=format&fit=crop'),
  coffee('Coffee', 'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?w=200&q=80&auto=format&fit=crop'),
  rent('Rent', 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=200&q=80&auto=format&fit=crop'),
  subscription('Subscription', 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=200&q=80&auto=format&fit=crop'),
  other('Other', 'https://images.unsplash.com/photo-1605642436856-14fbbe28b9c6?w=200&q=80&auto=format&fit=crop');

  final String label;
  final String imageUrl;
  const TransactionCategory(this.label, this.imageUrl);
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
