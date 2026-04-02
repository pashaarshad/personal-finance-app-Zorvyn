
class SavingsGoal {
  final String id;
  final String title;
  final double targetAmount;
  final double currentAmount;

  SavingsGoal({
    required this.id,
    required this.title,
    required this.targetAmount,
    this.currentAmount = 0.0,
  });
}
