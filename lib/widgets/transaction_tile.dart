import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import '../utils/currency_formatter.dart';

/// Reusable row tile displaying a single [Transaction] formatted in PKR.
class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction, this.onTap});

  final Transaction transaction;
  final VoidCallback? onTap;

  static const Map<String, IconData> _categoryIcons = <String, IconData>{
    'salary': Icons.account_balance_wallet_outlined,
    'freelance': Icons.laptop_mac_outlined,
    'groceries': Icons.shopping_bag_outlined,
    'transport': Icons.local_gas_station_outlined,
    'utilities': Icons.bolt_outlined,
    'dining': Icons.coffee_outlined,
    'health': Icons.medical_services_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isExpense = transaction.isExpense;
    final accentColor = isExpense ? AppColors.coralRed : AppColors.emeraldGreen;
    final iconData =
        _categoryIcons[transaction.category.toLowerCase()] ??
        (isExpense ? Icons.north_east_rounded : Icons.south_west_rounded);
    final formattedDate = CurrencyFormatter.formatDate(transaction.date);
    final formattedAmount = CurrencyFormatter.formatSignedPkr(
      transaction.amount,
      isExpense: isExpense,
    );

    return Material(
      color: AppColors.graphite,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                children: <Widget>[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: accentColor.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Icon(iconData, color: accentColor, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          transaction.title,
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${transaction.category} • $formattedDate',
                          style: textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth * 0.42,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        formattedAmount,
                        style: textTheme.labelLarge?.copyWith(
                          color: accentColor,
                          fontFeatures: AppTheme.tabularFigures,
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
