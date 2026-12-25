import 'package:intl/intl.dart';

/// Formats Pakistani Rupee (PKR) amounts and transaction dates using `intl`.
abstract final class CurrencyFormatter {
  static final NumberFormat _wholePkr = NumberFormat.currency(
    locale: 'en_PK',
    symbol: 'PKR ',
    decimalDigits: 0,
  );

  static final NumberFormat _decimalPkr = NumberFormat.currency(
    locale: 'en_PK',
    symbol: 'PKR ',
    decimalDigits: 2,
  );

  static final DateFormat _shortDate = DateFormat('dd MMM yyyy');
  static final DateFormat _fullDate = DateFormat('EEE, dd MMM yyyy');

  /// Formats [amount] as PKR, omitting `.00` for whole amounts.
  static String formatPkr(double amount) {
    final isNegative = amount < 0;
    final absAmount = amount.abs();
    final hasDecimals = absAmount % 1 != 0;
    final formatted = (hasDecimals ? _decimalPkr : _wholePkr).format(absAmount);
    return isNegative ? '-$formatted' : formatted;
  }

  /// Formats [amount] with an explicit `+` (income) or `-` (expense) prefix.
  static String formatSignedPkr(double amount, {required bool isExpense}) {
    final prefix = isExpense ? '-' : '+';
    return '$prefix${formatPkr(amount.abs())}';
  }

  /// Formats [date] as `Today`, `Yesterday`, or `dd MMM yyyy`.
  static String formatDate(DateTime date, {DateTime? reference}) {
    final now = reference ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diffDays = today.difference(target).inDays;

    if (diffDays == 0) return 'Today';
    if (diffDays == 1) return 'Yesterday';
    return _shortDate.format(date);
  }

  /// Formats [date] as a full weekday-month-year label (e.g. `Thu, 24 Dec 2026`).
  static String formatFullDate(DateTime date) => _fullDate.format(date);
}
