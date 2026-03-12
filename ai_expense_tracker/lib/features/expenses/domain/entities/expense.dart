class Expense {
  final int? id;
  final String store;
  final double amount;
  final String category;
  final DateTime date;

  Expense({
    this.id,
    required this.store,
    required this.amount,
    required this.category,
    required this.date,
  });
}