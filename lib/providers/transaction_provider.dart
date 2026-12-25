import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/transaction.dart';

/// Manages WalletWave's transactions and dynamic income/expense/balance totals.
class TransactionProvider extends ChangeNotifier {
  TransactionProvider() {
    _transactions = _buildSampleTransactions();
  }

  late List<Transaction> _transactions;

  UnmodifiableListView<Transaction> get transactions =>
      UnmodifiableListView<Transaction>(_transactions);

  double get totalIncome => _sumWhere((tx) => !tx.isExpense);

  double get totalExpenses => _sumWhere((tx) => tx.isExpense);

  double get totalBalance => totalIncome - totalExpenses;

  /// Percentage of total income saved; returns 0 safely when income is <= 0.
  double get savingsRate {
    if (totalIncome <= 0) return 0;
    return (totalBalance / totalIncome) * 100;
  }

  /// Adds a new transaction at the top of the list and recalculates totals.
  void addTransaction(Transaction transaction) {
    _transactions = <Transaction>[transaction, ..._transactions]
      ..sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  /// Removes [transaction] and immediately recalculates all totals.
  void removeTransaction(Transaction transaction) {
    _transactions = _transactions
        .where(
          (tx) => transaction.id != null
              ? tx.id != transaction.id
              : !identical(tx, transaction),
        )
        .toList();
    notifyListeners();
  }

  double _sumWhere(bool Function(Transaction tx) predicate) {
    var total = 0.0;
    for (final tx in _transactions) {
      if (predicate(tx)) {
        total += tx.amount;
      }
    }
    return total;
  }

  static List<Transaction> _buildSampleTransactions() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return <Transaction>[
      Transaction(
        id: 'tx_01',
        title: 'Monthly Tech Salary',
        amount: 185000,
        category: 'Salary',
        date: today,
        isExpense: false,
      ),
      Transaction(
        id: 'tx_02',
        title: 'Imtiaz Super Market',
        amount: 14500,
        category: 'Groceries',
        date: today,
        isExpense: true,
      ),
      Transaction(
        id: 'tx_03',
        title: 'UI/UX Freelance Sprint',
        amount: 45000,
        category: 'Freelance',
        date: today.subtract(const Duration(days: 1)),
        isExpense: false,
      ),
      Transaction(
        id: 'tx_04',
        title: 'PSO Fuel Refill',
        amount: 6800,
        category: 'Transport',
        date: today.subtract(const Duration(days: 1)),
        isExpense: true,
      ),
      Transaction(
        id: 'tx_05',
        title: 'Electricity Bill',
        amount: 18250,
        category: 'Utilities',
        date: today.subtract(const Duration(days: 2)),
        isExpense: true,
      ),
      Transaction(
        id: 'tx_06',
        title: 'Coffee & Artisan Bakery',
        amount: 2450,
        category: 'Dining',
        date: today.subtract(const Duration(days: 3)),
        isExpense: true,
      ),
      Transaction(
        id: 'tx_07',
        title: 'Nayatel Fiber Internet',
        amount: 4950,
        category: 'Utilities',
        date: today.subtract(const Duration(days: 4)),
        isExpense: true,
      ),
      Transaction(
        id: 'tx_08',
        title: 'Pharmacy & Wellness',
        amount: 3200,
        category: 'Health',
        date: today.subtract(const Duration(days: 5)),
        isExpense: true,
      ),
    ];
  }
}
