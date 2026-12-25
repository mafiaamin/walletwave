import 'package:flutter_test/flutter_test.dart';
import 'package:walletwave/models/transaction.dart';
import 'package:walletwave/providers/transaction_provider.dart';
import 'package:walletwave/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter', () {
    test('formats whole PKR amounts with comma separators', () {
      expect(CurrencyFormatter.formatPkr(185000), 'PKR 185,000');
      expect(CurrencyFormatter.formatPkr(-1250), '-PKR 1,250');
    });

    test('formats signed income and expense amounts', () {
      expect(
        CurrencyFormatter.formatSignedPkr(45000, isExpense: false),
        '+PKR 45,000',
      );
      expect(
        CurrencyFormatter.formatSignedPkr(14500, isExpense: true),
        '-PKR 14,500',
      );
    });
  });

  group('TransactionProvider', () {
    test('initializes 8 sample transactions and calculates totals', () {
      final provider = TransactionProvider();

      expect(provider.transactions.length, 8);
      expect(provider.totalIncome, 230000);
      expect(provider.totalExpenses, 50150);
      expect(provider.totalBalance, 179850);
      expect(provider.savingsRate, closeTo(78.195, 0.01));
    });

    test('handles zero-income savingsRate safely without division by zero', () {
      final provider = TransactionProvider();
      final incomeTransactions = provider.transactions
          .where((tx) => !tx.isExpense)
          .toList();

      for (final tx in incomeTransactions) {
        provider.removeTransaction(tx);
      }

      expect(provider.totalIncome, 0);
      expect(provider.savingsRate, 0);
      expect(provider.savingsRate.isFinite, isTrue);
    });

    test('addTransaction and removeTransaction recalculate totals', () {
      final provider = TransactionProvider();
      final added = Transaction(
        id: 'tx_new',
        title: 'Book Store',
        amount: 1500,
        category: 'Dining',
        date: DateTime.now(),
        isExpense: true,
      );

      provider.addTransaction(added);
      expect(provider.transactions.length, 9);
      expect(provider.totalExpenses, 51650);
      expect(provider.totalBalance, 178350);

      provider.removeTransaction(added);
      expect(provider.transactions.length, 8);
      expect(provider.totalExpenses, 50150);
      expect(provider.totalBalance, 179850);
    });
  });
}
