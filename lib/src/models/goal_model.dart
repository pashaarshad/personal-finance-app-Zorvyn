class GoalContribution {
  final String id;
  final double amount;
  final DateTime date;

  GoalContribution({
    required this.id,
    required this.amount,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'date': date.toIso8601String(),
    };
  }

  factory GoalContribution.fromMap(Map<dynamic, dynamic> map) {
    return GoalContribution(
      id: map['id'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
    );
  }
}

class GoalModel {
  final String id;
  final String title;
  final String emoji;
  final double targetAmount;
  final double currentAmount;
  final DateTime deadline;
  final DateTime createdAt;
  final List<GoalContribution> contributions;

  GoalModel({
    required this.id,
    required this.title,
    required this.emoji,
    required this.targetAmount,
    this.currentAmount = 0,
    required this.deadline,
    DateTime? createdAt,
    List<GoalContribution>? contributions,
  })  : createdAt = createdAt ?? DateTime.now(),
        contributions = contributions ?? [];

  double get progress => targetAmount > 0
      ? (currentAmount / targetAmount).clamp(0.0, 1.0)
      : 0.0;

  double get remainingAmount => (targetAmount - currentAmount).clamp(0, targetAmount);

  bool get isCompleted => currentAmount >= targetAmount;

  int get daysRemaining => deadline.difference(DateTime.now()).inDays;

  GoalModel copyWith({
    String? id,
    String? title,
    String? emoji,
    double? targetAmount,
    double? currentAmount,
    DateTime? deadline,
    DateTime? createdAt,
    List<GoalContribution>? contributions,
  }) {
    return GoalModel(
      id: id ?? this.id,
      title: title ?? this.title,
      emoji: emoji ?? this.emoji,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      deadline: deadline ?? this.deadline,
      createdAt: createdAt ?? this.createdAt,
      contributions: contributions ?? this.contributions,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'emoji': emoji,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'deadline': deadline.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'contributions': contributions.map((c) => c.toMap()).toList(),
    };
  }

  factory GoalModel.fromMap(Map<dynamic, dynamic> map) {
    return GoalModel(
      id: map['id'] as String,
      title: map['title'] as String,
      emoji: map['emoji'] as String,
      targetAmount: (map['targetAmount'] as num).toDouble(),
      currentAmount: (map['currentAmount'] as num).toDouble(),
      deadline: DateTime.parse(map['deadline'] as String),
      createdAt: DateTime.parse(map['createdAt'] as String),
      contributions: (map['contributions'] as List<dynamic>?)
              ?.map((c) => GoalContribution.fromMap(c as Map<dynamic, dynamic>))
              .toList() ??
          [],
    );
  }
}
