class BudgetModel {
  final String id;
  final String category;
  final double amount;
  final DateTime startDate;
  final DateTime endDate;

  const BudgetModel({
    required this.id,
    required this.category,
    required this.amount,
    required this.startDate,
    required this.endDate,
  });
}
