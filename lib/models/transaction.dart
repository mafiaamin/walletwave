/// Core model representing a personal finance transaction in WalletWave.
class Transaction {
  const Transaction({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.isExpense,
  });

  final String? id;
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  final bool isExpense;
}
